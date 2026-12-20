# 2026-12-02T21:21:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 && ls corrections/R011 2>/dev/null

# 2026-12-02T21:21:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 0

# 2026-12-02T21:22:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 1

# 2026-12-02T21:22:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 2

# 2026-12-02T21:22:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 3

# 2026-12-02T21:23:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 4

# 2026-12-02T21:23:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 5

# 2026-12-02T21:23:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 6

# 2026-12-02T21:24:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 7

# 2026-12-02T21:24:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 8

# 2026-12-02T21:25:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R011" && ls && python - <<'EOF'
import json
for f,k in [("the-visionary-of-novelty.html.json","E16"),("the-visual-process-is-the-artist-mirror.html.json","E15"),("the-vice-of-petty-souls.html.json","E2")]:
    d=json.load(open(f,encoding='utf-8')); d.pop(k,None)
    json.dump(d,open(f,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
    print(f,sorted(d))
EOF

# 2026-12-02T21:25:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 9

# 2026-12-02T21:25:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 10

# 2026-12-03T02:02:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 11

# 2026-12-03T02:02:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R011 12

# 2026-12-03T02:03:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R011 2>&1 | tail -40

# 2026-12-03T02:03:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R011/ro_fixes.json 2>&1 | tail -70

# 2026-12-03T02:03:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > /tmp/r011fix.json <<'EOF'
[{"ro": "viziunea-iti-inalta-asteptarile.html", "old": "propria lor structura psihică", "new": "propria lor structură psihică"}]
EOF
cp /tmp/r011fix.json corrections/R011/ro_fixes_retry.json && python ro_fix.py --batch corrections/R011/ro_fixes_retry.json && rm corrections/R011/ro_fixes_retry.json
