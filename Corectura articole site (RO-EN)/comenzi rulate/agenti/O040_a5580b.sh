# 2026-12-03T19:25:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O040

# 2026-12-03T19:25:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do echo "=== $i"; python show_ro.py O040 $i; done

# 2026-12-03T19:25:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6 7; do echo "=== $i"; python show_ro.py O040 $i; done

# 2026-12-03T19:26:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 8 9 10 11 12 13; do echo "=== $i"; python show_ro.py O040 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o040b.txt"; wc -c "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o040b.txt"

# 2026-12-03T19:26:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16 17 18 19 20; do echo "=== $i"; python show_ro.py O040 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o040c.txt"

# 2026-12-04T00:22:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 25,200p INSTRUCTIONS_RO.md; ls corrections/O040 2>/dev/null

# 2026-12-04T00:24:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O040/ro_fixes.json 2>&1 | tail -40

# 2026-12-04T00:24:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O040/ro_fixes.json 2>&1 | grep -v ": OK" | head; 

# 2026-12-04T00:24:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O040 16 | grep -o "Tamina, [a-z]* reușit"; python show_ro.py O040 16 | grep -o "prințes[a-z]* Tamina"

# 2026-12-04T00:24:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O040/ro_fixes_retry.json <<'EOF'
[{"ro": "meleagurile-tacute-ale-puterii.html", "old": "prințese Tamina, au reușit", "new": "prințese Tamina, a reușit"}]
EOF
python ro_fix.py --batch corrections/O040/ro_fixes_retry.json

# 2026-12-04T00:24:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in $(seq 0 20); do python show_ro.py O040 $i; done > /tmp/o040all.txt; python -c "
import json,sys
t=open(sys.argv[1],encoding='utf-8').read()
for e in json.load(open(sys.argv[2],encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['ro'],e['new'][:60])
print('done')" /tmp/o040all.txt corrections/O040/ro_fixes.json

# 2026-12-04T00:24:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && export PYTHONIOENCODING=utf-8; for i in $(seq 0 20); do python show_ro.py O040 $i; done > /tmp/o040all.txt; python -c "
import json,sys
t=open(sys.argv[1],encoding='utf-8').read()
for e in json.load(open(sys.argv[2],encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['ro'],e['new'][:60])
print('done')" /tmp/o040all.txt corrections/O040/ro_fixes.json

# 2026-12-04T00:24:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && wc -c /tmp/o040all.txt; grep -c "veșniciei" /tmp/o040all.txt; grep -o "o balanță a veșnici[a-z]*" /tmp/o040all.txt

# 2026-12-04T00:24:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -o "o balan.\{1,20\}" /tmp/o040all.txt | head -3; file /tmp/o040all.txt

# 2026-12-04T00:24:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -o "cole\?relată" /tmp/o040all.txt; grep -o "estecapabil\|este capabil" /tmp/o040all.txt; sed -n 1,60p ro_fix.py

# 2026-12-04T00:24:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat show_ro.py | head -40; grep -n "^RO\|^BACKUP_RO\|^OUT" pair.py

# 2026-12-04T00:25:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import json,os
from pair import RO
for f in ['corrections/O040/ro_fixes.json','corrections/O040/ro_fixes_retry.json']:
  for e in json.load(open(f,encoding='utf-8')):
    t=open(os.path.join(RO,e['ro']),encoding='utf-8').read().replace('\r\n','\n')
    if e['new'] not in t or (e['old'] not in e['new'] and e['old'] in t): print('CHECK',e['ro'],e['new'][:60])
print('done')"

# 2026-12-04T00:25:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import os,re
from pair import RO
t=open(os.path.join(RO,'intotdeauna-vederea-are-parte-de-recunostinta-ochilor.html'),encoding='utf-8').read()
print(re.findall(r'.{20}G\. Wells',t))"

# 2026-12-04T00:25:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py intotdeauna-vederea-are-parte-de-recunostinta-ochilor.html "un roman scris de G. Wells" "un roman scris de H. G. Wells"

# 2026-12-04T00:25:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import os,re
from pair import RO
t=open(os.path.join(RO,'intotdeauna-vederea-are-parte-de-recunostinta-ochilor.html'),encoding='utf-8').read()
i=t.find('G. Wells'); print(repr(t[i-30:i+10])); print(t.find('SASA-1'), t.find('SASA-2'), i)"

# 2026-12-04T00:25:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import os
from pair import RO
t=open(os.path.join(RO,'intotdeauna-vederea-are-parte-de-recunostinta-ochilor.html'),encoding='utf-8').read()
i=t.find('G. Wells'); print([hex(ord(c)) for c in t[i-20:i]])"

# 2026-12-04T00:25:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O040/ro_fixes_retry2.json <<'EOF'
[{"ro": "intotdeauna-vederea-are-parte-de-recunostinta-ochilor.html", "old": "roman scris de G. Wells", "new": "roman scris de H. G. Wells"}]
EOF
python ro_fix.py --batch corrections/O040/ro_fixes_retry2.json
