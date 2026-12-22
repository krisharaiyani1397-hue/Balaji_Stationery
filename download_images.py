"""Downloads real photos from Wikimedia Commons. Needs internet. Safe to run again."""
import json, time, urllib.parse, urllib.request
from pathlib import Path
from database import query

FOLDER = Path(__file__).parent / "static" / "uploads"
WORDS = ["Reynolds ", "Cello ", "Nataraj ", "Apsara ", "Classmate ", "Camlin ", " 30cm", " Pack", " Set"]
BETTER = {"Long Book": "notebook", "Office File": "ring binder", "Clear Folder": "file folder",
          "Geometry Box": "geometry set", "Compass": "drawing compass", "Sharpener": "pencil sharpener",
          "Highlighter": "highlighter pen", "Punching Machine": "hole punch", "ID Card Holder": "lanyard badge"}

def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": "BalajiStudentProject/1.0"})
    return urllib.request.urlopen(req, timeout=20).read()

for table, prefix in (("categories", "c"), ("products", "p")):
    for row in query(f"SELECT id, name, image FROM {table}"):
        if row["image"]:
            continue
        term = row["name"]
        for w in WORDS:
            term = term.replace(w, "")
        term = BETTER.get(term, term.split(" & ")[0])
        params = dict(action="query", format="json", generator="search", gsrnamespace=6, gsrlimit=1,
                      gsrsearch=f"filetype:bitmap {term}", prop="imageinfo", iiprop="url", iiurlwidth=500)
        try:
            data = json.loads(get("https://commons.wikimedia.org/w/api.php?" + urllib.parse.urlencode(params)))
            info = next(iter(data["query"]["pages"].values()))["imageinfo"][0]
            name = f"{prefix}{row['id']}." + info["thumburl"].split("?")[0].rsplit(".", 1)[-1].lower()
            (FOLDER / name).write_bytes(get(info["thumburl"]))
            query(f"UPDATE {table} SET image=%s WHERE id=%s", (name, row["id"]))
            with open(FOLDER / "credits.txt", "a", encoding="utf-8") as f:
                f.write(f"{name}: {info['descriptionurl']}\n")
            print("OK  ", row["name"])
        except Exception as error:
            print("SKIP", row["name"], error)
        time.sleep(1)
