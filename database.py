import mysql.connector
from config import DB

def connect():
    return mysql.connector.connect(**DB)

def query(sql, args=(), one=False):
    """Run one query. SELECT returns rows; other queries are saved (committed)."""
    con = connect()
    try:
        cur = con.cursor(dictionary=True)
        cur.execute(sql, args)
        if cur.with_rows:
            rows = cur.fetchall()
            return (rows[0] if rows else None) if one else rows
        con.commit()
        return cur.lastrowid
    finally:
        con.close()
