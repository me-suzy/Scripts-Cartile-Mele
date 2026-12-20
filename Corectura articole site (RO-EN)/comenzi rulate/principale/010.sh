# 2026-11-20T22:14:17 | Switch apply to per-article correction files and test
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
t=open('apply.py',encoding='utf-8').read()
old='''    corr = json.load(open(os.path.join(CD, name), encoding="utf-8"))'''
new='''    name = name.replace(".json", "") + ".json"
    batch = {it["en"]: it for it in json.load(open(os.path.join(BD, name), encoding="utf-8"))}
    d = os.path.join(CD, name[:-5]); corr = {}
    if os.path.isdir(d):  # per-article files: corrections/batch_NNN/<en file>.json
        for f in os.listdir(d):
            if f.endswith(".html.json"):
                try: corr[f[:-5]] = json.load(open(os.path.join(d, f), encoding="utf-8"))
                except Exception as e: log.append((f, "BAD JSON", e))
    elif os.path.exists(os.path.join(CD, name)):
        corr = json.load(open(os.path.join(CD, name), encoding="utf-8"))'''
assert old in t
t=t.replace('''    batch = {it["en"]: it for it in json.load(open(os.path.join(BD, name), encoding="utf-8"))}
'''+old, new)
open('apply.py','w',encoding='utf-8').write(t)
EOF
mkdir -p corrections/batch_095 && mv corrections/batch_095.json corrections/batch_095/the-master-of-the-world.html.json && python apply.py batch_095 && python show.py batch_001 | head -5
