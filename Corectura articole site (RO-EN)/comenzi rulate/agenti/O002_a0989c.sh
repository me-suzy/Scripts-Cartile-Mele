# 2026-12-03T07:04:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O002

# 2026-12-03T07:04:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O002 $i; done

# 2026-12-03T07:04:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5; do python show_ro.py O002 $i; done

# 2026-12-03T07:04:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 6 7 8; do python show_ro.py O002 $i; done

# 2026-12-03T07:05:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 9 10 11 12; do python show_ro.py O002 $i; done

# 2026-12-03T07:05:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -rl "a-blindmans-tear.html" --include=*.py . | head -2; find "/e/Carte/BB/17 - Site Leadership" -name "a-blindmans-tear.html" 2>/dev/null | head -3

# 2026-12-03T07:05:27 | 
grep -o "zone A[a-z]*\|area A[a-z]*\|Apha\|Alpha" "/e/Carte/BB/17 - Site Leadership/Principal 2022/en/a-blindmans-tear.html" | head

# 2026-12-03T07:05:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 13 14 15 16; do python show_ro.py O002 $i; done

# 2026-12-03T07:05:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18 19 20; do python show_ro.py O002 $i; done

# 2026-12-03T07:06:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O002/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T12:01:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O002/ro_fixes.json 2>&1 | grep -vc ": OK$"; echo; ls corrections/O002

# 2026-12-03T12:02:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O002 5 | grep -o "lemn\.*" ; python show_ro.py O002 20 | grep -o "dat s. iei" 

# 2026-12-03T12:02:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,200p ro_fix.py | head -120; sed -n 1,60p show_ro.py

# 2026-12-03T12:02:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import RO;import os
for f,k in [('pe-marginea-ghetii-trece-o-pisica.html','lemn.'),('pe-marginea-ghetii-trece-o-pisica.html','vedem.'),('un-departe-care-poate-deveni-tot-mai-aproape.html','dat s')]:
  t=open(os.path.join(RO,f),encoding='utf-8').read(); i=t.find(k); print(f,repr(t[i:i+12]), t.count(k))
"; grep -c "pe-marginea-ghetii\|un-departe-care" ro_fixes.log; grep "lemn\|vedem" ro_fixes.log

# 2026-12-03T12:02:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -c "^2026-12-03T09:0" ro_fixes.log; tail -3 ro_fixes.log | cut -c1-60; python ro_fix.py --batch corrections/O002/ro_fixes.json 2>&1 | grep -v "already applied\|found 0 times" | head

# 2026-12-03T12:02:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,collections
fx=json.load(open('corrections/O002/ro_fixes.json',encoding='utf-8'))
log=open('ro_fixes.log',encoding='utf-8').read().splitlines()
c=collections.Counter()
for x in fx:
  n=sum(1 for l in log if '\t'+x['ro']+'\t'+x['old']+'\t' in l)
  c[n]+=1
print(len(fx),c)
"

# 2026-12-03T12:02:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,collections
fx=json.load(open('corrections/O002/ro_fixes.json',encoding='utf-8'))
for k,v in collections.Counter(x['ro'] for x in fx).items(): print(v,k)
"
