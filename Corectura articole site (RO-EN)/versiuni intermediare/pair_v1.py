import os, re, json, sys
BASE = r"E:\Carte\BB\17 - Site Leadership\Principal"
EN = os.path.join(BASE, "en"); RO = os.path.join(BASE, "ro")
OUT = os.path.dirname(os.path.abspath(__file__))

def read(p):
    with open(p, encoding="utf-8", errors="replace") as f:
        return f.read()

def sasa(t):
    m = re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->", t, re.S)
    return m.group(1) if m else None

def paras(s):
    return re.findall(r"<p\b[^>]*>.*?</p>", s, re.S)

def flag(t, lang):
    m = re.search(r'<a href="([^"]+)"><img src="index_files/flag_lang_%s\.jpg"' % lang, t)
    return m.group(1).rsplit("/", 1)[-1] if m else None

pairs, problems = [], []
total_en = total_ro = 0
for fn in sorted(os.listdir(EN)):
    if not fn.endswith(".html"): continue
    t = read(os.path.join(EN, fn))
    s = sasa(t)
    if s is None: problems.append((fn, "no SASA")); continue
    ro = flag(t, "ro")
    if not ro or not os.path.exists(os.path.join(RO, ro)):
        problems.append((fn, "no RO file: %s" % ro)); continue
    rt = read(os.path.join(RO, ro)); rs = sasa(rt)
    if rs is None: problems.append((fn, "RO no SASA")); continue
    back = flag(rt, "en")
    pe, pr = paras(s), paras(rs)
    total_en += len(s); total_ro += len(rs)
    pairs.append({"en": fn, "ro": ro, "back_ok": back == fn, "n_en": len(pe), "n_ro": len(pr), "chars": len(s)})

json.dump(pairs, open(os.path.join(OUT, "pairs.json"), "w", encoding="utf-8"), indent=0)
print("pairs", len(pairs), "problems", len(problems), "EN chars", total_en, "RO chars", total_ro)
print("back mismatch", sum(not p["back_ok"] for p in pairs))
print("para count mismatch", sum(p["n_en"] != p["n_ro"] for p in pairs))
for p in problems[:40]: print(p)
