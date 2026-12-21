import pathlib, sys
sys.stdout.reconfigure(encoding='utf-8')
path = pathlib.Path(r'scripture\lib\services\prayer_collection.dart')
text = path.read_bytes().decode('utf-8')

def scan_literal(t, pos):
    assert t[pos] == "'", t[pos:pos+20]
    pos += 1
    depth = 0
    while pos < len(t):
        c = t[pos]
        if c == '\\':
            pos += 2
            continue
        if depth == 0 and c == "'":
            return pos + 1
        if c == '$' and pos + 1 < len(t) and t[pos+1] == '{':
            depth += 1
            pos += 2
            continue
        if depth > 0 and c == '}':
            depth -= 1
        pos += 1
    raise ValueError('unterminated literal')

def parse_concat(t, start):
    pos = start
    end = None
    while True:
        end = scan_literal(t, pos)
        nxt = end
        while nxt < len(t) and t[nxt] in ' \t\r\n':
            nxt += 1
        if nxt < len(t) and t[nxt] == "'":
            pos = nxt
            continue
        if nxt < len(t) and t[nxt] == ',':
            return t[start:end], nxt
        raise ValueError(f'unexpected char {t[nxt]!r} at {nxt}: {t[end-40:end+40]!r}')

def extract(entry_id):
    i = text.index(f"id: '{entry_id}'")
    b = text.index('body: L10nText(', i)
    start = text.index("'", b)
    hr, comma = parse_concat(text, start)
    en_start = comma + 1
    while text[en_start] in ' \t\r\n':
        en_start += 1
    en, en_comma = parse_concat(text, en_start)
    return (start, comma, hr), (en_start, en_comma, en)

entries = {
    'litany_loreto': ('_loretoLitanyHr', '_loretoLitanyEn'),
    'litany_st_joseph': ('_stJosephLitanyHr', '_stJosephLitanyEn'),
}
spans = []
consts = []
for eid, (hr_name, en_name) in entries.items():
    (hs, hc, hr), (es, ec, en) = extract(eid)
    print(eid, 'hr chars', len(hr), 'en chars', len(en))
    print(' hr head:', hr[:60].replace(chr(10),' '))
    print(' en head:', en[:60].replace(chr(10),' '))
    spans.append((es, ec, en_name))
    spans.append((hs, hc, hr_name))
    consts.append(f'const {hr_name} =\n    {hr};\nconst {en_name} =\n    {en};')

for s, e, name in sorted(spans, reverse=True):
    text = text[:s] + name + text[e+1:]

anchor = 'const _litanies = <PrayerTextData>['
assert text.count(anchor) == 1
insert = '\n'.join(consts) + '\n\n'
text = text.replace(anchor, insert + anchor, 1)
path.write_bytes(text.encode('utf-8'))
print('done')
for name in ('_loretoLitanyHr', '_loretoLitanyEn', '_stJosephLitanyHr', '_stJosephLitanyEn'):
    print(name, text.count(name))
