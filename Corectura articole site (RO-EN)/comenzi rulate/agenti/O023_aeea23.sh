# 2026-12-03T12:04:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O023

# 2026-12-03T12:04:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O023 $i; done

# 2026-12-03T12:05:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6; do python show_ro.py O023 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o023_b.txt"; for i in 7 8 9 10; do python show_ro.py O023 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o023_c.txt"; for i in 11 12 13 14 15; do python show_ro.py O023 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o023_d.txt"; for i in 16 17 18; do python show_ro.py O023 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o023_e.txt"; for i in 19 20 21; do python show_ro.py O023 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o023_f.txt"; echo ok

# 2026-12-03T12:06:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O023/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T19:23:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -c . corrections/O023/ro_fixes.json; grep -n '[!?]' corrections/O023/ro_fixes.json; python ro_fix.py --batch corrections/O023/ro_fixes.json 2>&1 | grep -v ": OK" | head

# 2026-12-03T19:23:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,subprocess
d=json.load(open('corrections/O023/ro_fixes.json',encoding='utf-8'))
import glob,os
miss=[]
for e in d:
    fs=glob.glob('../../**/'+e['ro'],recursive=True) if False else None
print(len(d))
"; python show_ro.py O023 0 | grep -c "fiecăruia\|Inevitabil\|negrul, și"; python show_ro.py O023 4 | grep -c "Marguerite\|Leverkühn, dar pe care\|te pui în contextul\|ăla de afară\|consideră „plin"; python show_ro.py O023 5 | grep -c "aceiași oameni\|autodepăși\|învăluite\|faptul că ai"; python show_ro.py O023 11 | grep -c "ceea ce urmează"

# 2026-12-03T19:23:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python show_ro.py O023 0 > /tmp/a0.txt; grep -c "Inevitabil" /tmp/a0.txt; grep -c "Inetitabil" /tmp/a0.txt; head -c 300 /tmp/a0.txt

# 2026-12-03T19:23:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,80p ro_fix.py

# 2026-12-03T19:23:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys,re;sys.stdout.reconfigure(encoding='utf-8')
from pair import RO
import os
t=open(os.path.join(RO,'cat-de-viu-a-ramas-in-amintirile-mele.html'),'rb').read().decode('utf-8')
m=re.search(r'<!-- SASA-1 -->(.*?)<!-- SASA-2 -->',t,re.S)
print(bool(m)); s=m.group(1) if m else ''
print('Inetitabil' in s, 'Inetitabil' in t, 'Inevitabil' in t, t.count('SASA'))
"; tail -5 ro_fixes.log

# 2026-12-03T19:23:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json
d=json.load(open('corrections/O023/ro_fixes.json',encoding='utf-8'))
log=open('ro_fixes.log',encoding='utf-8').read().splitlines()
L=set((l.split('\t')[1],l.split('\t')[2]) for l in log if l.count('\t')>=4)
miss=[e for e in d if (e['ro'],e['old']) not in L]
print(len(d),len(miss),miss)
"
