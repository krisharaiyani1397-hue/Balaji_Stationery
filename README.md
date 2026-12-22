# Balaji Stationery 
1. Install Python, VS Code and XAMPP.
2. In XAMPP start Apache and MySQL. Open http://localhost/phpmyadmin
3. Import tab: choose balaji_stationery.sql, then Go. (Import once. To reset, drop the database first.)
4. Open this folder in VS Code and open a terminal.
5. `python -m venv venv` then `venv\Scripts\activate` (Mac/Linux: `source venv/bin/activate`)
6. `pip install -r requirements.txt`
7. Copy `.env.example` to `.env`. Set SECRET_KEY, and DB_PASSWORD if your MySQL has one.
8. Test the connection: `python -c "from database import query; print(query('SELECT COUNT(*) n FROM products'))"` (expect 40)
9. `python app.py`, then open http://127.0.0.1:5000/

## Problems
- Can't connect: start MySQL in XAMPP and check DB_PORT.
- Access denied: check DB_USER and DB_PASSWORD.
- Unknown database / table not found: import balaji_stationery.sql.
- Missing module: activate venv and repeat step 6.
- Port 5000 busy: run `flask --app app run --port 5001`.
- Template or CSS missing: run from this folder and keep the folder names.

## Admin panel
http://127.0.0.1:5000/admin/login  (username `admin`, password `Admin@12345`, for local use only)

If you imported the earlier balaji_stationery.sql, drop the `balaji_stationery` database and import again.

## Your live data
`balaji_stationery.sql` is your current database (products, orders, users, offers). Images are in static/uploads.
Drop the old `balaji_stationery` database in phpMyAdmin first, then Import this file.
