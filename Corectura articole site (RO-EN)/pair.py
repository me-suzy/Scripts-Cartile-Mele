import os, re, json, hashlib
BASE = r"E:\Carte\BB\17 - Site Leadership\Principal"
EN = os.path.join(BASE, "en"); RO = os.path.join(BASE, "ro")
OUT = os.path.dirname(os.path.abspath(__file__))
BACKUP_EN = r"E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura"
BACKUP_RO = r"E:\Carte\BB\17 - Site Leadership\backup_ro_inainte_de_corectura"

def read(p):
    with open(p, "rb") as f:
        return f.read().decode("utf-8", errors="replace").replace("\r\n", "\n")

def sasa(t):
    m = re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->", t, re.S)
    return m.group(1) if m else None

def paras(s):
    return re.findall(r"<p\b[^>]*>.*?</p>", s, re.S)

def flag(t, lang):
    m = re.search(r'<a href="([^"]+)"><img src="index_files/flag_lang_%s\.jpg"' % lang, t)
    return m.group(1).rsplit("/", 1)[-1] if m else None

def h(s): return hashlib.md5(s.encode("utf-8")).hexdigest()

def all_pairs():
    pairs = []
    for fn in sorted(os.listdir(EN)):
        if not fn.endswith(".html"): continue
        t = read(os.path.join(EN, fn))
        if sasa(t) is None: continue
        ro = flag(t, "ro")
        if not ro or not os.path.exists(os.path.join(RO, ro)): continue
        rt = read(os.path.join(RO, ro))
        if sasa(rt) is None: continue
        pairs.append({"en": fn, "ro": ro, "back_ok": flag(rt, "en") == fn})
    return pairs
