# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 && ls corrections/R002 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 0

# 2026-12-02T21:19:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat apply.py | head -80; ls corrections | head

# 2026-12-02T21:19:58 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R002"

# 2026-12-02T21:20:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 1

# 2026-12-02T21:20:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 2

# 2026-12-02T21:21:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 3

# 2026-12-02T21:21:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 4

# 2026-12-02T21:21:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 5

# 2026-12-02T21:22:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 6

# 2026-12-02T21:22:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 7

# 2026-12-02T21:23:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 8

# 2026-12-02T21:23:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 9

# 2026-12-02T21:24:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 10

# 2026-12-02T21:24:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 11

# 2026-12-02T21:24:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R002 12

# 2026-12-03T02:02:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections/R002 && python apply.py R002

# 2026-12-03T02:02:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R002/ro_fixes.json 2>&1 | grep -v " 1 time" | head -40; python ro_fix.py --batch corrections/R002/ro_fixes.json 2>&1 | tail -3

# 2026-12-03T02:02:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "RO\b\|RO =" pair.py | head -5; python - <<'EOF'
import json,os,sys
sys.stdout.reconfigure(encoding="utf-8")
from pair import RO
for e in json.load(open("corrections/R002/ro_fixes.json",encoding="utf-8")):
    t=open(os.path.join(RO,e["ro"]),encoding="utf-8").read()
    if e["new"] not in t or (e["old"] in t and e["old"] not in e["new"]): print("PROBLEM",e)
print("checked")
EOF

# 2026-12-03T02:02:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys,os;sys.stdout.reconfigure(encoding='utf-8')
from pair import RO
t=open(os.path.join(RO,'sunetul-muzicii.html'),encoding='utf-8').read()
i=t.find('trebui');print(repr(t[i-30:i+40]))"

# 2026-12-03T02:02:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys,os,re;sys.stdout.reconfigure(encoding='utf-8')
from pair import RO
t=open(os.path.join(RO,'sunetul-muzicii.html'),encoding='utf-8').read()
for m in re.finditer('trebui',t): print(repr(t[m.start()-30:m.start()+30]))"
