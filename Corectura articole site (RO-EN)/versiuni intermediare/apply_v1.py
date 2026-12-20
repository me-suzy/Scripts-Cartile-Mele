"""Apply corrections: corrections/batch_NNN.json = {"<en file>": {"<E index>": "<new full <p> html>", ...}, ...}
Checks each target paragraph still matches the extracted original (hash), backs up the EN file once, then replaces."""
import os, re, json, sys, shutil, hashlib
from pair import EN, read, sasa, paras, OUT

BACKUP = r"E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura"
os.makedirs(BACKUP, exist_ok=True)
BD = os.path.join(OUT, "batches"); CD = os.path.join(OUT, "corrections")
def h(s): return hashlib.md5(s.encode("utf-8")).hexdigest()

def tags(s):  # structural signature: opening/closing tags with class, ignoring text
    return re.findall(r"</?(?:p|span|em|strong|b|i|a|br)\b[^>]*>", s)

log = []
for name in sys.argv[1:]:
    batch = {it["en"]: it for it in json.load(open(os.path.join(BD, name), encoding="utf-8"))}
    corr = json.load(open(os.path.join(CD, name), encoding="utf-8"))
    for fn, changes in corr.items():
        it = batch.get(fn)
        if not it: log.append((fn, "not in batch")); continue
        path = os.path.join(EN, fn)
        raw = open(path, "rb").read(); t = raw.decode("utf-8")
        s = sasa(t); cur = paras(s); new_s = s; n = 0
        for k, new in changes.items():
            i = int(str(k).lstrip("E"))
            old = it["en_paras"][i]
            if i >= len(cur) or h(cur[i]) != it["en_hash"][i]:
                if old == new: continue
                log.append((fn, i, "already changed / mismatch")); continue
            new = new.strip()
            if not re.match(r"<p\b[^>]*>.*</p>$", new, re.S): log.append((fn, i, "bad html")); continue
            if re.match(r"<p\b[^>]*>", new).group(0) != re.match(r"<p\b[^>]*>", old).group(0):
                log.append((fn, i, "p class changed - skipped")); continue
            if new_s.count(old) != 1: log.append((fn, i, "old not unique")); continue
            if new != old:
                new_s = new_s.replace(old, new, 1); n += 1
        if n:
            b = os.path.join(BACKUP, fn)
            if not os.path.exists(b): shutil.copy2(path, b)
            t2 = t.replace(s, new_s, 1)
            open(path, "wb").write(t2.encode("utf-8"))
        log.append((fn, "changed %d paragraphs" % n))
for l in log: print(*l)
