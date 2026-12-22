import os, re, secrets
from functools import wraps
from flask import Flask, render_template, request, redirect, url_for, session, flash, abort, jsonify, get_flashed_messages, send_from_directory
from werkzeug.security import generate_password_hash, check_password_hash
import config
from database import connect, query

app = Flask(__name__)
app.config.update(SECRET_KEY=config.SECRET_KEY, SESSION_COOKIE_SAMESITE="Lax")
PRICE = "COALESCE(p.discount_price, p.price)"

@app.before_request
def csrf_check():
    session.setdefault("csrf", secrets.token_hex(16))
    if request.method == "POST" and request.form.get("csrf") != session["csrf"]:
        abort(400)

@app.context_processor
def cart_count():
    n = 0
    if "user_id" in session:
        n = query("SELECT COALESCE(SUM(i.quantity),0) n FROM cart c JOIN cart_items i ON i.cart_id=c.id WHERE c.user_id=%s", (session["user_id"],), one=True)["n"]
    return {"cart_count": n}

def is_ajax():
    return request.headers.get("X-Requested-With") == "fetch"

def done(back, **extra):
    """Normal request: go to the page. Fetch request: send new counts as JSON."""
    if not is_ajax():
        return redirect(back)
    msgs, uid = get_flashed_messages(), session["user_id"]
    cart = query("SELECT COALESCE(SUM(i.quantity),0) n FROM cart c JOIN cart_items i ON i.cart_id=c.id WHERE c.user_id=%s", (uid,), one=True)["n"]
    wish = query("SELECT COUNT(*) n FROM wishlist w JOIN wishlist_items i ON i.wishlist_id=w.id WHERE w.user_id=%s", (uid,), one=True)["n"]
    return jsonify(msg=msgs[-1] if msgs else "Added to cart.", cart=int(cart), wish=int(wish), **extra)

@app.context_processor
def wish_count():
    if "user_id" not in session:
        return {"wish_count": 0}
    return {"wish_count": query("SELECT COUNT(*) n FROM wishlist w JOIN wishlist_items i ON i.wishlist_id=w.id WHERE w.user_id=%s", (session["user_id"],), one=True)["n"]}

@app.route("/favicon.ico")
def favicon():
    return send_from_directory(os.path.join(app.root_path, "static", "images"), "favicon.ico")

def login_required(view):
    @wraps(view)
    def wrapped(*a, **k):
        if "user_id" not in session:
            if is_ajax():
                return jsonify(login=url_for("login")), 401
            flash("Please log in first.")
            return redirect(url_for("login"))
        return view(*a, **k)
    return wrapped

@app.route("/")
def home():
    return products()

@app.route("/products")
def products():
    q, cat = request.args.get("q", "").strip(), request.args.get("category", type=int)
    top = request.args.get("max", type=float)
    sql = f"SELECT p.*, c.name category, {PRICE} final FROM products p JOIN categories c ON c.id=p.category_id WHERE p.is_active=1"
    args = []
    if q:
        sql += " AND (p.name LIKE %s OR p.brand LIKE %s OR c.name LIKE %s)"
        args += [f"%{q}%"] * 3
    if cat:
        sql += " AND p.category_id=%s"
        args.append(cat)
    if top is not None:
        sql += f" AND {PRICE}<=%s"
        args.append(top)
    order = {"low": "final", "high": "final DESC", "az": "p.name"}.get(request.args.get("sort"), "p.id DESC")
    cats = query("SELECT * FROM categories ORDER BY name")
    slides = ["home page image.png"] + [c["image"] for c in cats if c["image"]][:4]
    return render_template("products.html", items=query(sql + " ORDER BY " + order, args), categories=cats, slides=slides)

@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        f = request.form
        first, last, email, phone = (f.get(k, "").strip() for k in ("first_name", "last_name", "email", "phone"))
        pw = f.get("password", "")
        if not (first and last and re.fullmatch(r"[^@\s]+@[^@\s]+\.[^@\s]+", email) and re.fullmatch(r"[6-9]\d{9}", phone) and f.get("terms")):
            flash("Fill all fields with a valid email and 10-digit mobile number, and accept the terms.")
        elif len(pw) < 8 or pw != f.get("confirm"):
            flash("Passwords must match and have at least 8 characters.")
        elif query("SELECT id FROM users WHERE email=%s", (email,), one=True):
            flash("This email is already registered.")
        else:
            query("INSERT INTO users(first_name,last_name,email,phone,password_hash) VALUES(%s,%s,%s,%s,%s)",
                  (first, last, email, phone, generate_password_hash(pw)))
            flash("Account created. Please log in.")
            return redirect(url_for("login"))
    return render_template("account.html", register=True)

@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        user = query("SELECT * FROM users WHERE email=%s AND is_active=1", (request.form.get("email", ""),), one=True)
        if user and check_password_hash(user["password_hash"], request.form.get("password", "")):
            session.clear()
            session["user_id"] = user["id"]
            return redirect(url_for("home"))
        flash("Wrong email or password.")
    return render_template("account.html", register=False)

@app.post("/logout")
def logout():
    session.clear()
    return redirect(url_for("home"))

def cart_rows():
    return query(f"""SELECT p.id, p.name, p.price, p.stock, i.quantity, {PRICE} final
        FROM cart c JOIN cart_items i ON i.cart_id=c.id JOIN products p ON p.id=i.product_id
        WHERE c.user_id=%s""", (session["user_id"],))

@app.post("/cart/<int:pid>")
@login_required
def cart_update(pid):
    p = query("SELECT stock FROM products WHERE id=%s AND is_active=1", (pid,), one=True) or abort(404)
    query("INSERT IGNORE INTO cart(user_id) VALUES(%s)", (session["user_id"],))
    cid = query("SELECT id FROM cart WHERE user_id=%s", (session["user_id"],), one=True)["id"]
    old = query("SELECT quantity FROM cart_items WHERE cart_id=%s AND product_id=%s", (cid, pid), one=True)
    qty = (old["quantity"] if old else 0) + request.form.get("change", 1, type=int)
    if request.form.get("remove") or qty < 1:
        query("DELETE FROM cart_items WHERE cart_id=%s AND product_id=%s", (cid, pid))
    elif qty > p["stock"]:
        flash("Not enough stock.")
    else:
        query("INSERT INTO cart_items(cart_id,product_id,quantity) VALUES(%s,%s,%s) ON DUPLICATE KEY UPDATE quantity=%s", (cid, pid, qty, qty))
    return done(url_for("cart"))

@app.route("/cart", methods=["GET"])
@login_required
def cart():
    rows = cart_rows()
    total = sum(r["final"] * r["quantity"] for r in rows)
    saved = sum((r["price"] - r["final"]) * r["quantity"] for r in rows)
    shipping = 0 if total >= 499 or not rows else 40
    return render_template("cart.html", rows=rows, total=total, saved=saved, shipping=shipping)

@app.post("/checkout")
@login_required
def checkout():
    f, uid = request.form, session["user_id"]
    d = {k: f.get(k, "").strip() for k in ("name", "email", "phone", "address", "city", "state", "pin")}
    pay = f.get("payment")
    if not all(d.values()) or not re.fullmatch(r"\d{6}", d["pin"]) or pay not in ("COD", "Online (Demo)"):
        flash("Check your delivery details. PIN code needs 6 digits.")
        return redirect(url_for("cart"))
    con = connect()
    try:
        con.start_transaction()
        cur = con.cursor(dictionary=True)
        cur.execute(f"""SELECT p.id, p.name, p.stock, p.is_active, i.quantity, {PRICE} final, c.id cart_id
            FROM cart c JOIN cart_items i ON i.cart_id=c.id JOIN products p ON p.id=i.product_id
            WHERE c.user_id=%s FOR UPDATE""", (uid,))
        rows = cur.fetchall()
        if not rows or any(r["quantity"] > r["stock"] or not r["is_active"] for r in rows):
            con.rollback()
            flash("Your cart is empty or an item is out of stock.")
            return redirect(url_for("cart"))
        total = sum(r["final"] * r["quantity"] for r in rows)
        total += 0 if total >= 499 else 40
        cur.execute("""INSERT INTO orders(user_id,customer_name,email,phone,address,city,state,pin_code,payment_method,total_amount)
            VALUES(%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)""", (uid, *d.values(), pay, total))
        oid = cur.lastrowid
        for r in rows:
            cur.execute("INSERT INTO order_items(order_id,product_id,product_name,price,quantity) VALUES(%s,%s,%s,%s,%s)",
                        (oid, r["id"], r["name"], r["final"], r["quantity"]))
            cur.execute("UPDATE products SET stock=stock-%s WHERE id=%s", (r["quantity"], r["id"]))
        cur.execute("DELETE FROM cart_items WHERE cart_id=%s", (rows[0]["cart_id"],))
        con.commit()
    finally:
        con.close()
    flash(f"Order #{oid} placed.")
    return redirect(url_for("orders"))

@app.route("/orders")
@login_required
def orders():
    data = query("SELECT * FROM orders WHERE user_id=%s ORDER BY id DESC", (session["user_id"],))
    for o in data:
        o["lines"] = query("SELECT * FROM order_items WHERE order_id=%s", (o["id"],))
    return render_template("orders.html", orders=data)

from admin import admin
app.register_blueprint(admin)
app.config["MAX_CONTENT_LENGTH"] = 2 * 1024 * 1024

@app.route("/about")
def about():
    return render_template("about.html")

@app.route("/product/<int:pid>")
def detail(pid):
    p = query(f"SELECT p.*, {PRICE} final FROM products p WHERE id=%s AND is_active=1", (pid,), one=True) or abort(404)
    p["category"] = query("SELECT name FROM categories WHERE id=%s", (p["category_id"],), one=True)["name"]
    related = query(f"SELECT p.*, {PRICE} final FROM products p WHERE category_id=%s AND id<>%s AND is_active=1 LIMIT 4", (p["category_id"], pid))
    return render_template("detail.html", p=p, related=related)

@app.route("/contact", methods=["GET", "POST"])
def contact():
    if request.method == "POST":
        d = [request.form.get(k, "").strip() for k in ("name", "email", "phone", "subject", "message")]
        if all(d):
            query("INSERT INTO contact_messages(name,email,phone,subject,message) VALUES(%s,%s,%s,%s,%s)", d)
            flash("Message sent.")
            return redirect(url_for("contact"))
        flash("Fill in every field.")
    return render_template("contact.html")

@app.route("/wishlist")
@login_required
def wishlist():
    rows = query("SELECT p.* FROM wishlist w JOIN wishlist_items i ON i.wishlist_id=w.id JOIN products p ON p.id=i.product_id WHERE w.user_id=%s", (session["user_id"],))
    return render_template("wishlist.html", rows=rows)

@app.post("/wishlist/<int:pid>")
@login_required
def wish(pid):
    query("INSERT IGNORE INTO wishlist(user_id) VALUES(%s)", (session["user_id"],))
    wid = query("SELECT id FROM wishlist WHERE user_id=%s", (session["user_id"],), one=True)["id"]
    if query("SELECT 1 x FROM wishlist_items WHERE wishlist_id=%s AND product_id=%s", (wid, pid)):
        query("DELETE FROM wishlist_items WHERE wishlist_id=%s AND product_id=%s", (wid, pid))
        flash("Removed from wishlist.")
        wished = False
    else:
        query("INSERT IGNORE INTO wishlist_items(wishlist_id,product_id) VALUES(%s,%s)", (wid, pid))
        flash("Saved to wishlist.")
        wished = True
    return done(url_for("wishlist"), wished=wished)

INFO = {
    "faq": ("Questions and answers", [("How do I order?", "Register, add items to your cart and confirm the order."), ("Is online payment real?", "No. It is a demo and no money is charged.")]),
    "shipping": ("Shipping", [("Charges", "Rs. 40 below Rs. 499, free from Rs. 499."), ("Tracking", "See the status under My orders.")]),
    "returns": ("Returns", [("Damaged items", "Contact us within 7 days of delivery.")]),
    "terms": ("Terms and conditions", [("Use", "This is a student project. Orders are for demonstration.")]),
    "privacy": ("Privacy", [("Your data", "Details are stored in the shop database. Passwords are hashed.")]),
}

@app.route("/info/<slug>")
def info(slug):
    title, parts = INFO.get(slug) or abort(404)
    return render_template("info.html", title=title, parts=parts)

@app.route("/categories")
def categories():
    return render_template("categories.html", rows=query("SELECT * FROM categories ORDER BY name"))

@app.route("/offers")
def offers():
    rows = query("SELECT * FROM offers WHERE CURDATE() BETWEEN start_date AND end_date")
    for o in rows:
        o["items"] = query(f"SELECT p.*, {PRICE} final FROM product_offers x JOIN products p ON p.id=x.product_id WHERE x.offer_id=%s AND p.is_active=1", (o["id"],))
        o["banner"] = next((i["image"] for i in o["items"] if i["image"]), None)
    return render_template("offers.html", rows=rows)

@app.post("/subscribe")
def subscribe():
    email = request.form.get("email", "").strip()
    if "@" in email:
        query("INSERT IGNORE INTO newsletter_subscribers(email) VALUES(%s)", (email,))
        flash("Thank you for subscribing.")
    return redirect(url_for("home"))

@app.route("/profile", methods=["GET", "POST"])
@login_required
def profile():
    uid, f = session["user_id"], request.form
    user = query("SELECT * FROM users WHERE id=%s", (uid,), one=True)
    if request.method == "POST":
        first, last, phone = (f.get(k, "").strip() for k in ("first_name", "last_name", "phone"))
        new = f.get("new_password", "")
        if not (first and last and re.fullmatch(r"[6-9]\d{9}", phone)):
            flash("Enter your name and a valid mobile number.")
        elif new and (len(new) < 8 or not check_password_hash(user["password_hash"], f.get("old_password", ""))):
            flash("Check your current password. The new one needs 8 characters.")
        else:
            pw = generate_password_hash(new) if new else user["password_hash"]
            query("UPDATE users SET first_name=%s,last_name=%s,phone=%s,password_hash=%s WHERE id=%s", (first, last, phone, pw, uid))
            flash("Profile updated.")
        return redirect(url_for("profile"))
    return render_template("profile.html", u=user)

if __name__ == "__main__":
    app.run()
