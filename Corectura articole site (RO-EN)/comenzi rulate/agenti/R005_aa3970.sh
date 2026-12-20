# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 && ls corrections/R005 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 0

# 2026-12-02T21:19:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/R005 && echo '{}' > corrections/R005/the-supreme-law-of-creation.html.json && python show.py R005 1

# 2026-12-02T21:20:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 2

# 2026-12-02T21:20:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 3

# 2026-12-02T21:21:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 4

# 2026-12-02T21:21:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 5

# 2026-12-02T21:21:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 6

# 2026-12-02T21:22:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 7

# 2026-12-02T21:22:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 8

# 2026-12-02T21:22:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 9

# 2026-12-02T21:23:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 10

# 2026-12-02T21:23:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 11

# 2026-12-02T21:24:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 12

# 2026-12-02T21:24:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 13

# 2026-12-02T21:25:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R005 2>&1 | tail -40

# 2026-12-02T21:25:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R005/ro_fixes.json 2>&1 | tail -70

# 2026-12-02T21:25:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R005 1 | grep -o "care o define.\{0,15\}" ; python show.py R005 4 | grep -o "o c.nstientizezi" | od -c | head

# 2026-12-02T21:25:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "ro_dir\|RO_DIR\|\.html" ro_fix.py | head; python show.py R005 4 | grep -o "clipa când o.\{0,25\}"

# 2026-12-02T21:25:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,40p ro_fix.py | grep -n -i "path\|dir\|join" 

# 2026-12-02T21:25:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "^RO\|import" ro_fix.py common*.py 2>/dev/null | head; python -c "
import sys;sys.path.insert(0,'.')
import ro_fix,os
t=open(os.path.join(ro_fix.RO,'suprema-manifestare-a-vanitatii-omenesti.html'),encoding='utf-8',errors='replace').read()
i=t.find('dincolo de orice r');print(repr(t[i-40:i+5]))"

# 2026-12-02T21:25:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys;sys.path.insert(0,'.')
from pair import RO;import os
t=open(os.path.join(RO,'suprema-manifestare-a-vanitatii-omenesti.html'),encoding='utf-8',errors='replace').read()
i=t.find('dincolo de orice r');print(repr(t[i-40:i+5]))"

# 2026-12-02T21:25:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import sys;sys.path.insert(0,'.')
from pair import RO;import os
t=open(os.path.join(RO,'suprema-manifestare-a-vanitatii-omenesti.html'),encoding='utf-8',errors='replace').read()
i=t.find('dincolo de orice r');print(ascii(t[i-40:i+5]))"

# 2026-12-02T21:25:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/R005/ro_fixes_retry.json <<'EOF'
[
{"ro": "suprema-manifestare-a-vanitatii-omenesti.html", "old": "care o definește. dincolo", "new": "care o definește, dincolo"},
{"ro": "simfonia-ratacirii.html", "old": "o constientiezi", "new": "o conștientizezi"}
]
EOF
python ro_fix.py --batch corrections/R005/ro_fixes_retry.json

# 2026-12-02T21:25:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R005" && sed -i 's/"esența care o definește. dincolo", "new": "esența care o definește, dincolo"/"care o definește. dincolo", "new": "care o definește, dincolo"/; s/"o constientizezi"/"o constientiezi"/' ro_fixes.json && rm ro_fixes_retry.json && grep -n "dincolo\|constienti" ro_fixes.json
