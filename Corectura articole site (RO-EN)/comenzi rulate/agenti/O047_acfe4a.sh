# 2026-12-04T00:23:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O047

# 2026-12-04T00:23:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O047 $i; done

# 2026-12-04T00:23:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O047 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt

# 2026-12-04T00:24:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O047 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt

# 2026-12-04T00:24:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13 14 15; do python show_ro.py O047 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt

# 2026-12-04T00:24:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 16 17 18 19 20 21; do python show_ro.py O047 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/e.txt

# 2026-12-04T00:25:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O047/ro_fixes.json 2>&1 | grep -v -i "^ok\|applied" | head -40; python ro_fix.py --help 2>&1 | head -5

# 2026-12-04T00:25:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json;d=json.load(open('corrections/O047/ro_fixes.json',encoding='utf-8'));json.dump(d[40:],open('corrections/O047/ro_fixes_rest.json','w',encoding='utf-8'),ensure_ascii=False)" && python ro_fix.py --batch corrections/O047/ro_fixes_rest.json 2>&1

# 2026-12-04T00:25:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && rm corrections/O047/ro_fixes_rest.json; python show_ro.py O047 21 | grep -c "Victor Hugo\|nu poate fi adevărat\|se clatină"; python show_ro.py O047 16 | grep -o "nemurire.”</em></p>\|însemnare"; python show_ro.py O047 9 | grep -o "abuza de ele\|să simt"

# 2026-12-04T00:26:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O047 21 | grep -o "Victor .ugo\|nu poate .*adevărat"; grep -o "Victor .ugo" ../../*/focul-mistuitor-din-atelierul-de-creatie.html 2>/dev/null | head; sed -n 1,40p ro_fix.py

# 2026-12-04T00:26:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys;sys.path.insert(0,'.');from pair import RO;import os,re
t=open(os.path.join(RO,'focul-mistuitor-din-atelierul-de-creatie.html'),encoding='utf-8').read()
i=t.find('Yugo');print(repr(t[i-20:i+10]));print(t.find('SASA-1'),t.find('SASA-2'),i)
t=open(os.path.join(RO,'colectionarul-de-tablouri.html'),encoding='utf-8').read();print('ți-ai propus' in t, t.find('SASA-1'))"

# 2026-12-04T00:26:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys;sys.path.insert(0,'.');from pair import RO;import os
t=open(os.path.join(RO,'focul-mistuitor-din-atelierul-de-creatie.html'),encoding='utf-8').read()
print('Victor Hugo' in t,'nu poate fi adevărat' in t)"; grep -n "RO\b\|open(" show_ro.py | head; tail -5 ro_fixes.log 2>/dev/null || ls

# 2026-12-04T00:26:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json
d=json.load(open('corrections/O047/ro_fixes.json',encoding='utf-8'))
log=open('ro_fixes.log',encoding='utf-8').read()
miss=[x['old'] for x in d if ('\t'+x['ro']+'\t'+x['old']+'\t') not in log]
print(len(d),miss)"
