import os, uuid
from flask import Blueprint, render_template, request, redirect, url_for, session, flash, abort
from werkzeug.security import check_password_hash
from database import connect, query

admin = Blueprint("admin", __name__, url_prefix="/admin")
STATUSES = ["Pending", "Confirmed", "Processing", "Shipped", "Delivered", "Cancelled"]

@admin.before_request
def protect():
    if request.endpoint != "admin.login" and "admin_id" not in session:
        return redirect(url_for("admin.login"))

@admin.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        a = query("SELECT * FROM admins WHERE username=%s", (request.form.get("username"),), one=True)
        if a and check_password_hash(a["password_hash"], request.form.get("password", "")):
            session.clear()
            session["admin_id"] = a["id"]
            return redirect(url_for("admin.page"))
        flash("Wrong username or password.")
    return render_template("admin_login.html")

@admin.route("/", defaults={"section": "dashboard"})
@admin.route("/<any(products,categories,orders,customers,messages):section>")
def page(section):
    sql = {"dashboard": "SELECT id,name,stock FROM products WHERE stock<=10 ORDER BY stock",
           "products": "SELECT * FROM products ORDER BY id DESC",
           "categories": "SELECT * FROM categories ORDER BY name",
           "orders": "SELECT * FROM orders ORDER BY id DESC",
           "customers": "SELECT * FROM users ORDER BY id DESC",
           "messages": "SELECT * FROM contact_messages ORDER BY id DESC"}[section]
    stats = query("""SELECT (SELECT COUNT(*) FROM products) Products, (SELECT COUNT(*) FROM categories) Categories,
        (SELECT COUNT(*) FROM users) Customers, (SELECT COUNT(*) FROM orders) Orders,
        (SELECT COUNT(*) FROM orders WHERE status='Pending') Pending,
        (SELECT COALESCE(SUM(total_amount),0) FROM orders WHERE status<>'Cancelled') `Order value ₹`""", one=True)
    return render_template("admin.html", section=section, rows=query(sql), stats=stats, statuses=STATUSES)

@admin.route("/product/<int:pid>", methods=["GET", "POST"])
def product(pid):
    item = query("SELECT * FROM products WHERE id=%s", (pid,), one=True) if pid else {}
    if item is None:
        abort(404)
    if request.method == "POST":
        f = request.form
        try:
            price, stock = float(f["price"]), int(f["stock"])
            offer = float(f["discount_price"]) if f["discount_price"] else None
            if price <= 0 or stock < 0 or (offer is not None and not 0 < offer < price):
                raise ValueError
        except ValueError:
            flash("Check price, discount price (lower than price) and stock.")
            return redirect(request.url)
        image, file = item.get("image"), request.files.get("image")
        if file and file.filename:
            ext = file.filename.rsplit(".", 1)[-1].lower()
            if ext not in ("png", "jpg", "jpeg", "webp"):
                flash("Upload a PNG, JPG or WEBP image.")
                return redirect(request.url)
            image = f"{uuid.uuid4().hex}.{ext}"
            file.save(os.path.join(os.path.dirname(__file__), "static", "uploads", image))
        values = (f["name"].strip(), f["category_id"], f["brand"], f["description"], price, offer, stock, 1 if f.get("is_active") else 0, image)
        cols = "name,category_id,brand,description,price,discount_price,stock,is_active,image".split(",")
        if pid:
            query(f"UPDATE products SET {','.join(c + '=%s' for c in cols)} WHERE id=%s", (*values, pid))
        else:
            query(f"INSERT INTO products({','.join(cols)}) VALUES({','.join(['%s'] * 9)})", values)
        flash("Product saved.")
        return redirect(url_for("admin.page", section="products"))
    return render_template("product_form.html", p=item, categories=query("SELECT * FROM categories"))

@admin.post("/action/<name>/<int:key>")
def action(name, key):
    back = "categories"
    if name == "delete_product":
        query("DELETE FROM products WHERE id=%s", (key,))
        back = "products"
    elif name == "save_category":
        title = request.form.get("name", "").strip()
        if not title or query("SELECT id FROM categories WHERE name=%s AND id<>%s", (title, key), one=True):
            flash("Enter a new, unique category name.")
        elif key:
            query("UPDATE categories SET name=%s WHERE id=%s", (title, key))
        else:
            query("INSERT INTO categories(name) VALUES(%s)", (title,))
    elif name == "delete_category":
        if query("SELECT id FROM products WHERE category_id=%s LIMIT 1", (key,)):
            flash("This category still has products.")
        else:
            query("DELETE FROM categories WHERE id=%s", (key,))
    elif name == "toggle_user":
        query("UPDATE users SET is_active=1-is_active WHERE id=%s", (key,))
        back = "customers"
    elif name == "read":
        query("UPDATE contact_messages SET is_read=1 WHERE id=%s", (key,))
        back = "messages"
    elif name == "delete_message":
        query("DELETE FROM contact_messages WHERE id=%s", (key,))
        back = "messages"
    elif name == "status" and request.form.get("status") in STATUSES:
        new, back = request.form["status"], "orders"
        con = connect()
        try:
            con.start_transaction()
            cur = con.cursor()
            cur.execute("SELECT status FROM orders WHERE id=%s FOR UPDATE", (key,))
            row = cur.fetchone()
            if row and row[0] != "Cancelled":
                if new == "Cancelled":  # return items to stock, only once
                    cur.execute("UPDATE products p JOIN order_items i ON i.product_id=p.id SET p.stock=p.stock+i.quantity WHERE i.order_id=%s", (key,))
                cur.execute("UPDATE orders SET status=%s WHERE id=%s", (new, key))
            con.commit()
        finally:
            con.close()
    return redirect(url_for("admin.page", section=back))
