"""
Build assets/curated_verses.json -- the pool of verses shown on the Verse tab.

Inputs
  good_verses.json   the original hand-picked list (book/chapter/verse/category)
  EXTRA              more picks, defined below
  assets/bible.db    KJV + Croatian text (see generate_db.py)

What this script fixes on top of the raw database text
  * KJV verses that stop mid-sentence on a comma are extended with the following
    verse(s), and the entry is stored as a range (end_verse) -- "Romans 8:38-39".
  * The Croatian translation numbers Psalm titles as verses, so for many Psalms
    the Croatian text at "chapter:verse" belongs to a different verse than the
    English one. The offsets below line the two languages up again, and any
    title text glued to the front of a Croatian verse is removed.
  * A few chapters are numbered differently in the two translations (Joel,
    Malachi, Isaiah 9 ...); HR_REMAP points at the right Croatian verse.

The app cleans the remaining cosmetic things (trailing , ; : and "$ALEF"-style
acrostic markers) at display time, see lib/database/models/verse_text.dart.

Run:  python build_curated.py          (writes assets/curated_verses.json)
      python build_curated.py --report (also prints every entry for review)
"""

import json
import re
import sqlite3
import sys

DB = "assets/bible.db"
OUT = "assets/curated_verses.json"
MAX_RANGE = 3          # never merge more than this many verses into one entry
MAX_CHARS = 420        # longer than this is too much for the verse screen

# Dropped on purpose: the Croatian text for these does not exist in the source.
EXCLUDE = {("Psalm", 150, 6)}

BOOK_MAP = {"Psalm": "Psalms", "Song of Solomon": "Song of Songs"}

# Croatian Psalm text sits `offset` verses later than the English verse
# (the title is counted as verse 1, or 1-2 for psalms like 51). 0 = aligned.
PSALM_HR_OFFSET = {
    4: 1, 5: 1, 8: 1, 9: 1, 13: 1, 18: 1, 19: 1, 20: 1, 30: 1, 34: 1, 40: 1,
    42: 1, 46: 1, 51: 2, 55: 1, 56: 1, 57: 1, 61: 1, 62: 1, 63: 1, 84: 1,
    # filled in / verified from the review output
    22: 1, 31: 1, 36: 1, 41: 1, 48: 1, 59: 1, 60: 1, 68: 1, 77: 1, 80: 1,
    85: 1, 88: 1, 89: 1, 92: 1, 102: 1, 109: 1, 140: 1, 142: 1, 143: 0,
}

# (book, chapter, verse) in KJV numbering -> (chapter, verse) in the Croatian
# text, for places where the two translations number verses differently.
HR_REMAP = {
    ("Isaiah", 9, 6): (9, 5),
    ("Isaiah", 64, 8): (64, 7),
    ("Joel", 2, 28): (3, 1),
}

TITLE_WORDS = (
    r"Psalam|Davidov[ae]?|Molitva|Miktam|Hodočasnička pjesma|Poučna pjesma|"
    r"Zahvalnica|Hvalospjev|Asafov|Salomonov[ae]?|Zborovođi|Pjesma|"
    r"Mojsija, sluge Božjega|Aleluja!"
)
TITLE_RE = re.compile(rf"^(?:(?:{TITLE_WORDS})\.?\s+)+")
MARKER_RE = re.compile(r"\s*\$[^\W\d_]+\s*")
PART_RE = re.compile(r"\[\d+[a-z]\]\s*")  # "[6a]" part markers: drop the marker, keep the text
# The dataset folds trailing Hebrew-numbered verses into the last row of a
# chapter as "[ (Psalms 55:24) text ]" -- we pull those back out by number.
EXTRA_RE = re.compile(r"\[\s*\(([^)]+?)\s(\d+):(\d+)\)\s*(.*?)\s*\]", re.S)
BAD_CHARS = set("§#÷[]/")
# The Croatian source has stray Latin-1 characters in a few words.
HR_FIXES = {"TÓa": "Ta", "prÓava": "prava"}
HR_ALLOWED = set(
    "abcdefghijklmnopqrstuvwxyzčćžšđABCDEFGHIJKLMNOPQRSTUVWXYZČĆŽŠĐ0123456789 .,;:!?'\"’‘“”-()—–"
)

# fmt: off
EXTRA = [
    # --- Torah & history ---
    ("Genesis", 1, 1, "creation"), ("Genesis", 1, 27, "identity"), ("Genesis", 2, 18, "relationships"),
    ("Genesis", 28, 15, "presence"), ("Genesis", 50, 20, "providence"), ("Genesis", 12, 2, "blessing"),
    ("Exodus", 14, 14, "trust"), ("Exodus", 15, 2, "worship"), ("Exodus", 33, 14, "rest"),
    ("Exodus", 20, 12, "family"), ("Exodus", 34, 6, "character"),
    ("Numbers", 6, 24, "blessing", 26), ("Numbers", 23, 19, "faithfulness"),
    ("Deuteronomy", 6, 5, "love"), ("Deuteronomy", 31, 6, "courage"), ("Deuteronomy", 31, 8, "courage"),
    ("Deuteronomy", 7, 9, "faithfulness"), ("Deuteronomy", 33, 27, "security"), ("Deuteronomy", 4, 29, "seeking God"),
    ("Joshua", 24, 15, "commitment"), ("Joshua", 23, 14, "faithfulness"),
    ("1 Samuel", 16, 7, "heart"), ("1 Samuel", 2, 2, "worship"), ("1 Samuel", 12, 24, "gratitude"),
    ("2 Samuel", 22, 31, "trust"), ("2 Samuel", 22, 3, "protection"),
    ("1 Kings", 8, 23, "faithfulness"),
    ("1 Chronicles", 16, 11, "seeking God"), ("1 Chronicles", 16, 34, "gratitude"), ("1 Chronicles", 29, 11, "worship"),
    ("1 Chronicles", 28, 9, "seeking God"), ("1 Chronicles", 16, 29, "worship"),
    ("2 Chronicles", 7, 14, "repentance"), ("2 Chronicles", 16, 9, "faithfulness"), ("2 Chronicles", 20, 15, "courage"),
    ("2 Chronicles", 15, 7, "perseverance"),
    ("Nehemiah", 8, 10, "joy"), ("Nehemiah", 9, 17, "forgiveness"),
    ("Esther", 4, 14, "purpose"),
    ("Job", 23, 10, "trials"), ("Job", 42, 2, "sovereignty"), ("Job", 1, 21, "trials"), ("Job", 12, 10, "life"),
    # --- Psalms ---
    ("Psalm", 18, 30, "trust"), ("Psalm", 18, 1, "love"), ("Psalm", 23, 2, "rest"), ("Psalm", 23, 3, "guidance"),
    ("Psalm", 23, 5, "provision"), ("Psalm", 25, 1, "trust"), ("Psalm", 27, 13, "hope"), ("Psalm", 29, 11, "peace"),
    ("Psalm", 31, 24, "courage"), ("Psalm", 33, 4, "truth"), ("Psalm", 33, 12, "blessing"), ("Psalm", 33, 18, "hope"),
    ("Psalm", 34, 1, "gratitude"), ("Psalm", 34, 14, "peace"), ("Psalm", 36, 5, "faithfulness"), ("Psalm", 36, 9, "life"),
    ("Psalm", 37, 3, "trust"), ("Psalm", 37, 23, "guidance"), ("Psalm", 40, 8, "obedience"), ("Psalm", 48, 14, "guidance"),
    ("Psalm", 50, 15, "prayer"), ("Psalm", 51, 12, "restoration"), ("Psalm", 59, 16, "worship"),
    ("Psalm", 63, 3, "worship"), ("Psalm", 66, 20, "prayer"), ("Psalm", 68, 19, "gratitude"), ("Psalm", 71, 5, "hope"),
    ("Psalm", 73, 28, "closeness to God"), ("Psalm", 77, 14, "worship"), ("Psalm", 84, 10, "longing for God"),
    ("Psalm", 89, 1, "faithfulness"), ("Psalm", 90, 1, "security"), ("Psalm", 91, 4, "protection"),
    ("Psalm", 91, 11, "protection"), ("Psalm", 92, 1, "gratitude"), ("Psalm", 94, 18, "comfort"),
    ("Psalm", 95, 6, "worship"), ("Psalm", 96, 1, "worship"), ("Psalm", 98, 1, "worship"), ("Psalm", 100, 4, "gratitude"),
    ("Psalm", 103, 3, "forgiveness", 5), ("Psalm", 103, 13, "compassion"), ("Psalm", 104, 33, "worship"),
    ("Psalm", 107, 9, "provision"), ("Psalm", 111, 10, "wisdom"), ("Psalm", 115, 1, "worship"),
    ("Psalm", 118, 6, "courage"), ("Psalm", 118, 8, "trust"), ("Psalm", 118, 14, "strength"),
    ("Psalm", 119, 9, "purity"), ("Psalm", 119, 18, "scripture"), ("Psalm", 119, 114, "hope"),
    ("Psalm", 119, 130, "scripture"), ("Psalm", 119, 165, "peace"), ("Psalm", 121, 3, "protection"),
    ("Psalm", 122, 1, "joy"), ("Psalm", 126, 3, "joy"), ("Psalm", 136, 1, "gratitude"), ("Psalm", 138, 3, "prayer"),
    ("Psalm", 139, 17, "knowing God"), ("Psalm", 143, 8, "guidance"), ("Psalm", 143, 10, "guidance"),
    ("Psalm", 145, 3, "worship"), ("Psalm", 145, 8, "grace"), ("Psalm", 145, 14, "comfort"), ("Psalm", 149, 4, "joy"),
    ("Psalm", 16, 9, "joy"), ("Psalm", 19, 7, "scripture"), ("Psalm", 30, 5, "joy"), ("Psalm", 55, 17, "prayer"),
    ("Psalm", 62, 2, "security"), ("Psalm", 86, 15, "grace"), ("Psalm", 116, 5, "grace"), ("Psalm", 147, 5, "worship"),
    # --- Proverbs & wisdom ---
    ("Proverbs", 1, 7, "wisdom"), ("Proverbs", 4, 23, "heart"), ("Proverbs", 10, 12, "love"), ("Proverbs", 11, 25, "generosity"),
    ("Proverbs", 12, 25, "anxiety"), ("Proverbs", 13, 20, "relationships"), ("Proverbs", 15, 1, "communication"),
    ("Proverbs", 16, 3, "trust"), ("Proverbs", 16, 9, "guidance"), ("Proverbs", 16, 24, "kindness"),
    ("Proverbs", 17, 17, "friendship"), ("Proverbs", 17, 22, "joy"), ("Proverbs", 18, 10, "protection"),
    ("Proverbs", 18, 21, "communication"), ("Proverbs", 18, 24, "friendship"), ("Proverbs", 19, 21, "purpose"),
    ("Proverbs", 22, 1, "character"), ("Proverbs", 22, 6, "parenting"), ("Proverbs", 27, 17, "friendship"),
    ("Proverbs", 28, 13, "confession"), ("Proverbs", 29, 25, "trust"), ("Proverbs", 31, 25, "character"),
    ("Proverbs", 31, 30, "character"), ("Proverbs", 15, 13, "joy"), ("Proverbs", 3, 13, "wisdom"),
    ("Proverbs", 14, 26, "security"), ("Proverbs", 21, 21, "righteousness"), ("Proverbs", 30, 5, "scripture"),
    ("Ecclesiastes", 3, 11, "providence"), ("Ecclesiastes", 4, 9, "friendship"), ("Ecclesiastes", 4, 12, "unity"),
    ("Ecclesiastes", 9, 10, "work"), ("Ecclesiastes", 12, 13, "obedience"), ("Ecclesiastes", 7, 8, "patience"),
    ("Song of Solomon", 2, 4, "love"),
    # --- Prophets ---
    ("Isaiah", 1, 18, "forgiveness"), ("Isaiah", 6, 8, "calling"), ("Isaiah", 9, 6, "prophecy"), ("Isaiah", 12, 2, "trust"),
    ("Isaiah", 26, 3, "peace"), ("Isaiah", 26, 4, "trust"), ("Isaiah", 30, 15, "rest"), ("Isaiah", 30, 21, "guidance"),
    ("Isaiah", 40, 8, "scripture"), ("Isaiah", 40, 11, "shepherd"), ("Isaiah", 40, 31, "strength"),
    ("Isaiah", 41, 10, "courage"), ("Isaiah", 41, 13, "courage"), ("Isaiah", 43, 1, "identity"), ("Isaiah", 43, 2, "presence"),
    ("Isaiah", 43, 19, "renewal"), ("Isaiah", 44, 22, "forgiveness"), ("Isaiah", 45, 22, "salvation"),
    ("Isaiah", 46, 4, "faithfulness"), ("Isaiah", 49, 15, "love"), ("Isaiah", 53, 5, "redemption"),
    ("Isaiah", 53, 6, "redemption"), ("Isaiah", 54, 10, "love"), ("Isaiah", 54, 17, "protection"),
    ("Isaiah", 55, 6, "seeking God"), ("Isaiah", 55, 8, "sovereignty"), ("Isaiah", 55, 11, "scripture"),
    ("Isaiah", 58, 11, "guidance"), ("Isaiah", 64, 8, "identity"), ("Isaiah", 40, 28, "strength"),
    ("Jeremiah", 1, 5, "calling"), ("Jeremiah", 17, 7, "trust"), ("Jeremiah", 17, 8, "trust"), ("Jeremiah", 29, 13, "seeking God"),
    ("Jeremiah", 31, 3, "love"), ("Jeremiah", 32, 17, "power"), ("Jeremiah", 33, 3, "prayer"), ("Jeremiah", 23, 24, "presence"),
    ("Lamentations", 3, 22, "faithfulness", 23), ("Lamentations", 3, 25, "hope"),
    ("Ezekiel", 36, 26, "renewal"), ("Ezekiel", 34, 11, "shepherd"),
    ("Daniel", 12, 3, "witness"),
    ("Joel", 2, 28, "spirit"), ("Hosea", 6, 3, "knowing God"),
    ("Micah", 6, 8, "righteousness"), ("Micah", 7, 7, "hope"), ("Nahum", 1, 7, "protection"),
    ("Habakkuk", 3, 19, "strength"), ("Zephaniah", 3, 17, "love"), ("Zechariah", 4, 6, "spirit"),
    ("Malachi", 3, 10, "generosity"),
    # --- Gospels & Acts ---
    ("Matthew", 5, 3, "humility"), ("Matthew", 5, 4, "comfort"), ("Matthew", 5, 5, "humility"), ("Matthew", 5, 6, "righteousness"),
    ("Matthew", 5, 7, "compassion"), ("Matthew", 5, 8, "purity"), ("Matthew", 5, 9, "peace"), ("Matthew", 5, 14, "witness"),
    ("Matthew", 5, 16, "witness"), ("Matthew", 6, 21, "priorities"), ("Matthew", 6, 33, "priorities"), ("Matthew", 6, 34, "anxiety"),
    ("Matthew", 7, 12, "kindness"), ("Matthew", 11, 28, "rest"), ("Matthew", 11, 29, "rest"), ("Matthew", 18, 20, "fellowship"),
    ("Matthew", 19, 26, "power"), ("Matthew", 22, 37, "love"), ("Matthew", 22, 39, "love"), ("Matthew", 28, 20, "presence"),
    ("Matthew", 24, 35, "scripture"), ("Matthew", 4, 4, "scripture"), ("Matthew", 4, 19, "discipleship"),
    ("Matthew", 16, 26, "priorities"), ("Matthew", 6, 14, "forgiveness"), ("Matthew", 5, 10, "perseverance"),
    ("Mark", 9, 23, "faith"), ("Mark", 10, 27, "power"), ("Mark", 11, 24, "prayer"), ("Mark", 12, 30, "love"),
    ("Mark", 16, 15, "mission"), ("Mark", 10, 45, "service"), ("Mark", 12, 31, "love"),
    ("Luke", 1, 37, "power"), ("Luke", 6, 31, "kindness"), ("Luke", 6, 37, "forgiveness"), ("Luke", 6, 38, "generosity"),
    ("Luke", 11, 9, "prayer"), ("Luke", 18, 27, "power"), ("Luke", 19, 10, "salvation"), ("Luke", 2, 11, "gospel"),
    ("Luke", 12, 15, "priorities"), ("Luke", 10, 27, "love"), ("Luke", 15, 7, "repentance"), ("Luke", 9, 23, "discipleship"),
    ("John", 1, 1, "deity"), ("John", 1, 14, "deity"), ("John", 3, 17, "salvation"), ("John", 4, 24, "worship"),
    ("John", 6, 35, "provision"), ("John", 8, 12, "light"), ("John", 8, 32, "freedom"), ("John", 10, 10, "life"),
    ("John", 10, 11, "shepherd"), ("John", 11, 25, "resurrection", 26), ("John", 13, 34, "love"), ("John", 13, 35, "love"),
    ("John", 14, 1, "comfort"), ("John", 14, 6, "truth"), ("John", 14, 15, "obedience"), ("John", 14, 27, "peace"),
    ("John", 15, 5, "abiding"), ("John", 15, 9, "abiding"), ("John", 15, 12, "love"), ("John", 15, 13, "love"),
    ("John", 16, 33, "peace"), ("John", 17, 3, "knowing God"), ("John", 20, 29, "faith"), ("John", 1, 12, "identity"),
    ("John", 6, 47, "salvation"), ("John", 5, 24, "salvation"), ("John", 3, 36, "salvation"),
    ("Acts", 1, 8, "mission"), ("Acts", 2, 38, "repentance"), ("Acts", 4, 12, "salvation"), ("Acts", 16, 31, "salvation"),
    ("Acts", 20, 35, "generosity"), ("Acts", 17, 28, "life"),
    # --- Epistles & Revelation ---
    ("Romans", 1, 16, "gospel"), ("Romans", 5, 5, "hope"), ("Romans", 8, 1, "grace"), ("Romans", 8, 18, "hope"),
    ("Romans", 8, 31, "security"), ("Romans", 8, 37, "victory"), ("Romans", 8, 38, "love", 39), ("Romans", 10, 17, "faith"),
    ("Romans", 12, 2, "transformation"), ("Romans", 12, 21, "good vs evil"), ("Romans", 13, 10, "love"),
    ("Romans", 15, 13, "hope"), ("Romans", 12, 1, "worship"), ("Romans", 14, 8, "life"), ("Romans", 6, 4, "new life"),
    ("1 Corinthians", 10, 13, "temptation"), ("1 Corinthians", 10, 31, "purpose"), ("1 Corinthians", 15, 57, "victory"),
    ("1 Corinthians", 15, 58, "perseverance"), ("1 Corinthians", 16, 13, "courage", 14), ("1 Corinthians", 6, 19, "identity", 20),
    ("1 Corinthians", 9, 24, "perseverance"), ("1 Corinthians", 2, 9, "hope"), ("1 Corinthians", 1, 18, "gospel"),
    ("2 Corinthians", 3, 17, "freedom"), ("2 Corinthians", 4, 16, "renewal"), ("2 Corinthians", 5, 7, "faith"),
    ("2 Corinthians", 5, 17, "new life"), ("2 Corinthians", 9, 7, "generosity"), ("2 Corinthians", 12, 9, "grace"),
    ("2 Corinthians", 4, 18, "perspective"), ("2 Corinthians", 1, 20, "promise"), ("2 Corinthians", 12, 10, "strength"),
    ("Galatians", 2, 20, "identity"), ("Galatians", 5, 1, "freedom"), ("Galatians", 6, 2, "community"),
    ("Galatians", 6, 9, "perseverance"), ("Galatians", 3, 28, "unity"), ("Galatians", 5, 13, "service"),
    ("Ephesians", 3, 20, "power"), ("Ephesians", 4, 32, "forgiveness"), ("Ephesians", 6, 10, "strength"),
    ("Ephesians", 2, 10, "purpose"), ("Ephesians", 6, 11, "spiritual warfare"),
    ("Philippians", 3, 14, "perseverance"), ("Philippians", 4, 4, "joy"), ("Philippians", 4, 6, "anxiety", 7),
    ("Philippians", 4, 8, "thinking"), ("Philippians", 4, 19, "provision"), ("Philippians", 2, 13, "purpose"),
    ("Philippians", 4, 11, "contentment"),
    ("Colossians", 3, 2, "priorities"), ("Colossians", 3, 13, "forgiveness"), ("Colossians", 3, 14, "love"),
    ("Colossians", 3, 17, "gratitude"), ("Colossians", 3, 15, "peace"), ("Colossians", 3, 16, "scripture"),
    ("1 Thessalonians", 5, 16, "joy", 18), ("1 Thessalonians", 5, 11, "encouragement"),
    ("2 Thessalonians", 3, 3, "protection"), ("2 Thessalonians", 3, 16, "peace"),
    ("1 Timothy", 4, 12, "youth"), ("1 Timothy", 6, 6, "contentment"), ("1 Timothy", 1, 15, "gospel"),
    ("2 Timothy", 1, 7, "courage"), ("2 Timothy", 2, 15, "scripture"), ("Titus", 2, 11, "grace"),
    ("Hebrews", 4, 12, "scripture"), ("Hebrews", 4, 16, "grace"), ("Hebrews", 11, 1, "faith"), ("Hebrews", 11, 6, "faith"),
    ("Hebrews", 12, 2, "perseverance"), ("Hebrews", 13, 5, "contentment"), ("Hebrews", 13, 8, "faithfulness"),
    ("Hebrews", 10, 23, "hope"), ("Hebrews", 13, 6, "courage"), ("Hebrews", 10, 24, "community"),
    ("James", 1, 5, "wisdom"), ("James", 1, 17, "gratitude"), ("James", 1, 22, "obedience"), ("James", 4, 7, "spiritual warfare"),
    ("James", 4, 8, "closeness to God"), ("James", 5, 16, "prayer"), ("James", 1, 12, "perseverance"), ("James", 4, 10, "humility"),
    ("1 Peter", 5, 7, "anxiety"), ("1 Peter", 4, 8, "love"), ("1 Peter", 2, 24, "redemption"), ("1 Peter", 5, 6, "humility"),
    ("2 Peter", 3, 9, "patience"), ("2 Peter", 1, 3, "provision"),
    ("1 John", 1, 9, "confession"), ("1 John", 3, 1, "identity"), ("1 John", 3, 18, "love"), ("1 John", 4, 4, "victory"),
    ("1 John", 4, 7, "love"), ("1 John", 4, 8, "love"), ("1 John", 4, 18, "love"), ("1 John", 4, 19, "love"),
    ("1 John", 5, 4, "victory"), ("1 John", 4, 16, "love"),
    ("Jude", 1, 24, "security", 25),
    ("Revelation", 3, 20, "closeness to God"), ("Revelation", 21, 4, "hope"), ("Revelation", 21, 5, "renewal"),
    ("Revelation", 1, 8, "deity"), ("Revelation", 22, 13, "deity"), ("Revelation", 3, 8, "faithfulness"),
]
# fmt: on


def load_refs():
    """Original curated list first (keeps its order), then EXTRA, de-duplicated."""
    with open("good_verses.json", encoding="utf-8") as f:
        original = json.load(f)
    refs, seen = [], set()
    for e in original:
        if (e["book"], e["chapter"], e["verse"]) in EXCLUDE:
            continue
        refs.append((e["book"], e["chapter"], e["verse"], e["category"], None))
        seen.add((e["book"], e["chapter"], e["verse"]))
    for t in EXTRA:
        book, ch, v, cat = t[:4]
        end = t[4] if len(t) > 4 else None
        if (book, ch, v) in seen:
            continue
        seen.add((book, ch, v))
        refs.append((book, ch, v, cat, end))
    return refs


class Bible:
    def __init__(self, path):
        self.c = sqlite3.connect(path)

    def row(self, book, ch, v):
        return self.c.execute(
            "SELECT id, text_en, text_hr FROM bible_table "
            "WHERE book_name_en=? AND chapter=? AND verse=?",
            (book, ch, v),
        ).fetchone()


def hr_verse_text(bible, book, ch, v):
    """Croatian text of verse `v`, handling verses folded into another row."""
    row = bible.row(book, ch, v)
    if row and (row[2] or "").strip():
        main = EXTRA_RE.sub("", row[2])
        main = PART_RE.sub("", main)
        main = MARKER_RE.sub(" ", main)
        return re.sub(r"\s+", " ", main).strip()
    # not a row of its own: look for it as a folded-in block of this chapter
    for (txt,) in bible.c.execute(
        "SELECT text_hr FROM bible_table WHERE book_name_en=? AND chapter=?", (book, ch)
    ):
        for m in EXTRA_RE.finditer(txt or ""):
            if int(m.group(2)) == ch and int(m.group(3)) == v:
                return re.sub(r"\s+", " ", PART_RE.sub("", m.group(4))).strip()
    return ""


def ends_open(text):
    """True when the sentence clearly continues into the next verse."""
    return text.rstrip().endswith(",")


def hr_pos(book, ch, v):
    """Where the Croatian text for KJV `ch:v` lives."""
    if (book, ch, v) in HR_REMAP:
        return HR_REMAP[(book, ch, v)]
    if book == "Psalms":
        return ch, v + PSALM_HR_OFFSET.get(ch, 0)
    return ch, v


def build_entry(bible, ref, report):
    short, ch, v, cat, end = ref
    book = BOOK_MAP.get(short, short)
    first = bible.row(book, ch, v)
    if first is None:
        report.append(f"MISSING {short} {ch}:{v}")
        return None
    last = end or v
    en_parts, hr_parts = [], []
    cur = v
    while True:
        row = bible.row(book, ch, cur)
        if row is None:
            break
        en_parts.append((row[1] or "").strip())
        hch, hv = hr_pos(book, ch, cur)
        hr_parts.append(hr_verse_text(bible, book, hch, hv))
        if cur >= last and not ends_open(en_parts[-1]):
            break
        if cur - v + 1 >= MAX_RANGE:
            break
        cur += 1
    en = " ".join(en_parts)
    hr = " ".join(hr_parts) if all(hr_parts) else ""
    hr = re.sub(r"\s+", " ", hr).strip()
    if book == "Psalms" and hr:
        hr = TITLE_RE.sub("", hr)

    for wrong, right in HR_FIXES.items():
        hr = hr.replace(wrong, right)
    if hr and any(c not in HR_ALLOWED for c in hr):
        report.append(f"HR-DROPPED (odd characters {sorted({c for c in hr if c not in HR_ALLOWED})}) {short} {ch}:{v}")
        hr = ""

    if not en or any(c in BAD_CHARS for c in en + hr):
        report.append(f"BADTEXT {short} {ch}:{v}")
        return None
    if len(en) > MAX_CHARS:
        report.append(f"TOOLONG {short} {ch}:{v} ({len(en)})")
        return None
    entry = {
        "id": first[0],
        "book": book,
        "chapter": ch,
        "verse": v,
        "category": cat,
        "en": re.sub(r"\s+", " ", en).strip(),
        "hr": hr,
    }
    if cur > v:
        entry["end_verse"] = cur
    return entry


def main():
    review = "--report" in sys.argv
    bible = Bible(DB)
    refs = load_refs()
    report, entries = [], []
    for ref in refs:
        e = build_entry(bible, ref, report)
        if e:
            entries.append(e)

    with open(OUT, "w", encoding="utf-8") as f:
        json.dump(entries, f, ensure_ascii=False, indent=0)

    merged = [e for e in entries if "end_verse" in e]
    no_hr = [e for e in entries if not e["hr"]]
    print(f"refs: {len(refs)}  written: {len(entries)}  merged ranges: {len(merged)}  english-only: {len(no_hr)}")
    for line in report:
        print(line)
    if review:
        for e in entries:
            r = f"{e['book']} {e['chapter']}:{e['verse']}" + (f"-{e['end_verse']}" if "end_verse" in e else "")
            print(f"{r:24} EN {e['en'][:70]!r}\n{'':24} HR {e['hr'][:70]!r}")


if __name__ == "__main__":
    main()
