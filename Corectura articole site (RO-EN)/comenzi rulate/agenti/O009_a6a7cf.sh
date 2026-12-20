# 2026-12-03T07:06:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O009

# 2026-12-03T07:06:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O009 0

# 2026-12-03T07:06:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O009 1

# 2026-12-03T07:06:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O009 2

# 2026-12-03T12:02:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O009 $i; done

# 2026-12-03T12:02:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O009 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o9b.txt"; echo ok

# 2026-12-03T12:02:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13 14 15; do python show_ro.py O009 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o9c.txt"; echo ok

# 2026-12-03T12:03:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O009/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T12:03:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O009/ro_fixes.json 2>&1 | grep -v ": OK" | head; python ro_fix.py --batch corrections/O009/ro_fixes.json 2>&1 | grep -c ": OK"

# 2026-12-03T12:03:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,glob,os,sys
fx=json.load(open('corrections/O009/ro_fixes.json',encoding='utf-8'))
import show_ro
" 2>/dev/null; grep -n "ro_dir\|RO_DIR\|= r'\|=r\"" ro_fix.py | head

# 2026-12-03T12:03:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -40 ro_fix.py

# 2026-12-03T12:03:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json
from pair import OUT
import os
fx=json.load(open('corrections/O009/ro_fixes.json',encoding='utf-8'))
log=open(os.path.join(OUT,'ro_fixes.log'),encoding='utf-8').read()
miss=[x for x in fx if ('\t'+x['ro']+'\t'+x['old']+'\t->\t'+x['new']+'\n') not in log]
print(len(fx),'missing',len(miss))
for x in miss: print(x)
"
