"""
Build assets/bible.db for the Scripture app.

Downloads the full English (KJV) and Croatian (croatia) Bibles from the
getBible v2 dataset (both Public Domain / GPL, 66 books, identical
book/chapter/verse layout) and merges them into a single offline SQLite
database, then generates a 365-day "whole Bible in a year" reading plan.

Tables produced:
  bible_table(id, book_number, book_name_en, book_name_hr, testament,
              chapter, verse, text_en, text_hr)   -- whole Bible, id in canonical order
  favorites(verse_id UNIQUE)                       -- user saved verses
  reading_plan(day, stream, start_id, end_id, ref_en, ref_hr)
      stream is one of 'ot' (Old Testament excl. Psalms), 'nt', 'psalm'.
      A day's reading for a stream = verses with id BETWEEN start_id AND end_id
      (the OT stream additionally excludes book_number 19 / Psalms).

Run:  python generate_db.py
"""

import os
import sqlite3
import sys

import requests

API = "https://api.getbible.net/v2/{key}.json"
CACHE_DIR = ".bible_cache"
PLAN_DAYS = 365
PSALMS_BOOK = 19          # book number of Psalms in the 66-book canon
OT_LAST_BOOK = 39         # books 1..39 = Old Testament, 40..66 = New Testament


def fetch_translation(key):
    """Download a translation JSON, caching it locally so reruns are offline."""
    os.makedirs(CACHE_DIR, exist_ok=True)
    cache_path = os.path.join(CACHE_DIR, f"{key}.json")
    if os.path.exists(cache_path):
        print(f"  using cached {cache_path}")
        with open(cache_path, "r", encoding="utf-8") as f:
            import json
            return json.load(f)

    url = API.format(key=key)
    print(f"  downloading {url} ...")
    resp = requests.get(url, timeout=120)
    resp.raise_for_status()
    with open(cache_path, "wb") as f:
        f.write(resp.content)
    return resp.json()


def index_translation(data):
    """
    Return:
      verses: dict {(book_nr, chapter, verse): text}
      book_names: dict {book_nr: book_name}
    """
    verses = {}
    book_names = {}
    for book in data["books"]:
        nr = book["nr"]
        book_names[nr] = book["name"]
        for chap in book["chapters"]:
            c = chap["chapter"]
            for v in chap["verses"]:
                verses[(nr, c, v["verse"])] = (v["text"] or "").strip()
    return verses, book_names


def build_rows(en, hr):
    """Merge the two translations into ordered bible_table rows (without ids)."""
    en_verses, en_books = index_translation(en)
    hr_verses, hr_books = index_translation(hr)

    # Union of all verse keys present in either translation, canonical order.
    keys = sorted(set(en_verses) | set(hr_verses))

    rows = []
    for (nr, chapter, verse) in keys:
        testament = "OT" if nr <= OT_LAST_BOOK else "NT"
        rows.append({
            "book_number": nr,
            "book_name_en": en_books.get(nr, f"Book {nr}"),
            "book_name_hr": hr_books.get(nr, en_books.get(nr, f"Book {nr}")),
            "testament": testament,
            "chapter": chapter,
            "verse": verse,
            "text_en": en_verses.get((nr, chapter, verse), ""),
            "text_hr": hr_verses.get((nr, chapter, verse), ""),
        })
    return rows


def make_reference(rows, start_idx, end_idx, lang):
    """Human-readable passage label, e.g. 'Genesis 1:1 - 2:7' or 'Psalms 3'."""
    name_key = "book_name_en" if lang == "en" else "book_name_hr"
    a = rows[start_idx]
    b = rows[end_idx]

    if a is b or (a["book_number"] == b["book_number"]
                  and a["chapter"] == b["chapter"]
                  and a["verse"] == b["verse"]):
        return f"{a[name_key]} {a['chapter']}:{a['verse']}"

    if a["book_number"] == b["book_number"]:
        if a["chapter"] == b["chapter"]:
            return f"{a[name_key]} {a['chapter']}:{a['verse']}-{b['verse']}"
        return f"{a[name_key]} {a['chapter']}:{a['verse']} - {b['chapter']}:{b['verse']}"

    # spans more than one book (only happens in the OT stream)
    return (f"{a[name_key]} {a['chapter']}:{a['verse']} - "
            f"{b[name_key]} {b['chapter']}:{b['verse']}")


def build_plan(rows):
    """
    Split the three streams into PLAN_DAYS contiguous segments each.
    Returns a list of (day, stream, start_id, end_id, ref_en, ref_hr).
    `rows` must already carry an 'id' field.
    """
    streams = {
        "ot": [i for i, r in enumerate(rows)
               if r["testament"] == "OT" and r["book_number"] != PSALMS_BOOK],
        "nt": [i for i, r in enumerate(rows) if r["testament"] == "NT"],
        "psalm": [i for i, r in enumerate(rows) if r["book_number"] == PSALMS_BOOK],
    }

    plan = []
    for stream, idxs in streams.items():
        n = len(idxs)
        if n < PLAN_DAYS:
            raise RuntimeError(f"stream {stream} has only {n} verses (<{PLAN_DAYS})")
        for day in range(PLAN_DAYS):
            lo = idxs[day * n // PLAN_DAYS]
            hi = idxs[(day + 1) * n // PLAN_DAYS - 1]
            plan.append((
                day + 1,
                stream,
                rows[lo]["id"],
                rows[hi]["id"],
                make_reference(rows, lo, hi, "en"),
                make_reference(rows, lo, hi, "hr"),
            ))
    return plan


def main():
    print("Fetching translations...")
    en = fetch_translation("kjv")
    hr = fetch_translation("croatia")

    print("Merging verses...")
    rows = build_rows(en, hr)
    for i, r in enumerate(rows, start=1):
        r["id"] = i
    print(f"  {len(rows)} verses total")

    print("Building 365-day reading plan...")
    plan = build_plan(rows)
    print(f"  {len(plan)} plan segments ({PLAN_DAYS} days x 3 streams)")

    os.makedirs("assets", exist_ok=True)
    db_path = "assets/bible.db"
    if os.path.exists(db_path):
        os.remove(db_path)

    print(f"Writing {db_path}...")
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("""
        CREATE TABLE bible_table (
            id INTEGER PRIMARY KEY,
            book_number INTEGER,
            book_name_en TEXT,
            book_name_hr TEXT,
            testament TEXT,
            chapter INTEGER,
            verse INTEGER,
            text_en TEXT,
            text_hr TEXT
        )
    """)
    cur.execute("CREATE INDEX idx_bible_loc ON bible_table(book_number, chapter, verse)")
    cur.execute("CREATE TABLE favorites (verse_id INTEGER UNIQUE)")
    cur.execute("""
        CREATE TABLE reading_plan (
            day INTEGER,
            stream TEXT,
            start_id INTEGER,
            end_id INTEGER,
            ref_en TEXT,
            ref_hr TEXT,
            PRIMARY KEY (day, stream)
        )
    """)

    cur.executemany(
        """INSERT INTO bible_table
           (id, book_number, book_name_en, book_name_hr, testament,
            chapter, verse, text_en, text_hr)
           VALUES (?,?,?,?,?,?,?,?,?)""",
        [(r["id"], r["book_number"], r["book_name_en"], r["book_name_hr"],
          r["testament"], r["chapter"], r["verse"], r["text_en"], r["text_hr"])
         for r in rows],
    )
    cur.executemany(
        """INSERT INTO reading_plan (day, stream, start_id, end_id, ref_en, ref_hr)
           VALUES (?,?,?,?,?,?)""",
        plan,
    )
    conn.commit()

    # sanity report
    cur.execute("SELECT COUNT(*) FROM bible_table")
    print(f"  bible_table rows: {cur.fetchone()[0]}")
    cur.execute("SELECT ref_en FROM reading_plan WHERE day=1 ORDER BY stream")
    print("  day 1 refs:", [r[0] for r in cur.fetchall()])
    cur.execute(f"SELECT ref_en FROM reading_plan WHERE day={PLAN_DAYS} ORDER BY stream")
    print(f"  day {PLAN_DAYS} refs:", [r[0] for r in cur.fetchall()])
    conn.close()
    print("Done.")


if __name__ == "__main__":
    # ensure UTF-8 console output on Windows
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except Exception:
        pass
    main()
