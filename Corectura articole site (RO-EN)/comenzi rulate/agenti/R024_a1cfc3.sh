# 2026-12-03T07:02:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 && ls corrections/R024 2>/dev/null

# 2026-12-03T07:02:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 0

# 2026-12-03T07:02:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 1

# 2026-12-03T07:02:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 2

# 2026-12-03T07:03:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 3

# 2026-12-03T07:03:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 4

# 2026-12-03T07:04:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 5

# 2026-12-03T07:04:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 6

# 2026-12-03T07:04:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 7

# 2026-12-03T07:05:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 8

# 2026-12-03T07:05:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,60p show.py | head -80; ls; grep -n "fisiere\|EN_DIR\|en_dir" config*.py common*.py 2>/dev/null | head

# 2026-12-03T07:05:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat apply.py | head -80

# 2026-12-03T07:05:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 9

# 2026-12-03T07:05:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 10

# 2026-12-03T07:06:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 11

# 2026-12-03T07:06:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R024 12

# 2026-12-03T12:02:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R024 && python ro_fix.py --batch corrections/R024/ro_fixes.json

# 2026-12-03T12:02:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,os
from pair import EN
for it in json.load(open('batches/R024.json',encoding='utf-8')):
    p=os.path.join(EN,it['en'])
    try: open(p,'rb').read().decode('utf-8')
    except Exception as e: print(it['en'],e)
"; grep -rl "0x92\|cp1252\|windows-1252" *.py

# 2026-12-03T12:02:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mv corrections/R024/you-have-no-right-over-me.html.json corrections/R024/you-have-no-right-over-me.html.json.pending_encoding && python apply.py R024 && python ro_fix.py --batch corrections/R024/ro_fixes.json

# 2026-12-03T12:02:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,os
from pair import EN
for f in sorted(os.listdir('corrections/R024')):
    if not f.endswith('.html.json'): continue
    c=json.load(open('corrections/R024/'+f,encoding='utf-8'))
    t=open(os.path.join(EN,f[:-5]),encoding='utf-8').read().replace('\r\n','\n')
    miss=[k for k,v in c.items() if v.strip() not in t]
    print(f, len(c), 'missing:', miss)
"
