"""python apply.py <batch> [<batch> ...]
Applies corrections/<batch>/<en file>.json  ({"E3": "<p ...>...</p>", ...}).
A paragraph is replaced only if it still equals the extracted original (hash), keeping the same <p ...> tag.
Backs up each EN file once before its first change."""
import os, re, json, sys, shutil
from pair import EN, sasa, paras, h, OUT, BACKUP_EN
sys.stdout.reconfigure(encoding="utf-8")
BD = os.path.join(OUT, "batches"); CD = os.path.join(OUT, "corrections")
os.makedirs(BACKUP_EN, exist_ok=True)
log = []
for name in sys.argv[1:]:
    name = name.replace(".json", "")
    batch = {it["en"]: it for it in json.load(open(os.path.join(BD, name + ".json"), encoding="utf-8"))}
    d = os.path.join(CD, name); corr = {}
    if os.path.isdir(d):
        for f in os.listdir(d):
            if f.endswith(".html.json"):
                try: corr[f[:-5]] = json.load(open(os.path.join(d, f), encoding="utf-8"))
                except Exception as e: log.append((f, "BAD JSON", e))
    for fn, changes in corr.items():
        it = batch.get(fn)
        if not it: log.append((fn, "not in batch")); continue
        path = os.path.join(EN, fn)
        t = open(path, "rb").read().decode("utf-8")
        s_raw = sasa(t)
        crlf = "\r\n" in s_raw and s_raw.count("\n") == s_raw.count("\r\n")
        s = s_raw.replace("\r\n", "\n"); cur = paras(s); new_s = s; n = 0
        for k, new in changes.items():
            i = int(str(k).lstrip("E"))
            if i >= len(it["en_paras"]): log.append((fn, i, "index out of range")); continue
            old = it["en_paras"][i]
            if i >= len(cur) or h(cur[i]) != it["en_hash"][i]:
                if old.strip() != new.strip(): log.append((fn, i, "already changed / mismatch"))
                continue
            new = new.strip()
            if not re.match(r"<p\b[^>]*>.*</p>$", new, re.S): log.append((fn, i, "bad html")); continue
            if re.match(r"<p\b[^>]*>", new).group(0) != re.match(r"<p\b[^>]*>", old).group(0):
                log.append((fn, i, "p class changed - skipped")); continue
            if new_s.count(old) != 1: log.append((fn, i, "old not unique")); continue
            if new != old: new_s = new_s.replace(old, new, 1); n += 1
        if n:
            b = os.path.join(BACKUP_EN, fn)
            if not os.path.exists(b): shutil.copy2(path, b)
            if crlf: new_s = new_s.replace("\n", "\r\n")
            assert t.count(s_raw) == 1, fn
            open(path, "wb").write(t.replace(s_raw, new_s, 1).encode("utf-8"))
        log.append((fn, "changed %d paragraphs" % n))
for l in log: print(*l)
