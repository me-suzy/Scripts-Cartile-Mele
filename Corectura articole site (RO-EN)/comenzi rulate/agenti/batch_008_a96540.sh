# 2026-11-20T22:15:07 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 && ls corrections/batch_008 2>/dev/null

# 2026-11-20T22:15:10 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 0

# 2026-11-20T22:15:41 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 1

# 2026-11-20T22:16:01 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 2

# 2026-11-20T22:16:34 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 3

# 2026-11-20T22:16:56 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 4

# 2026-11-20T22:17:16 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 5

# 2026-11-20T22:17:33 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 6

# 2026-11-21T02:07:44 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && ls corrections/batch_008 && python show.py batch_008 7

# 2026-11-21T02:08:09 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 8

# 2026-11-21T02:08:35 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 9

# 2026-11-21T02:09:03 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 10

# 2026-11-21T02:09:30 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 11

# 2026-11-21T02:09:52 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 12

# 2026-11-21T02:10:16 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_008 13

# 2026-11-21T02:10:40 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_008

# 2026-11-21T02:10:46 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && grep -n "mismatch" -B15 apply.py | head -50

# 2026-11-21T02:10:50 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && sed -n 1,20p apply.py; sed -n 37,70p apply.py

# 2026-11-21T02:10:57 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python -c "
import json,os
from pair import EN,sasa,paras
b={it['en']:it for it in json.load(open('batches/batch_008.json',encoding='utf-8'))} if os.path.exists('batches/batch_008.json') else None
" ; ls; python - <<'EOF'
import json,os,hashlib
from pair import EN,sasa,paras,OUT
b={it['en']:it for it in json.load(open(os.path.join(OUT,'batches','batch_008.json'),encoding='utf-8'))}
it=b['a-symptomatology-of-existentiality.html']
t=open(os.path.join(EN,'a-symptomatology-of-existentiality.html'),encoding='utf-8').read()
cur=paras(sasa(t))
print(len(cur)); print(repr(it['en_paras'][16])); print(repr(cur[16]))
EOF

# 2026-11-21T02:11:05 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
import json,os,hashlib
from pair import EN,sasa,paras,OUT
h=lambda s:hashlib.md5(s.encode()).hexdigest()
b={it['en']:it for it in json.load(open(os.path.join(OUT,'batches','batch_008.json'),encoding='utf-8'))}
it=b['a-symptomatology-of-existentiality.html']
raw=open(os.path.join(EN,'a-symptomatology-of-existentiality.html'),'rb').read()
print(b'\r\n' in raw)
t=raw.decode('utf-8'); cur=paras(sasa(t))
print(h(cur[16]),it['en_hash'][16],h(it['en_paras'][16]))
print(sasa(t).count(it['en_paras'][16]))
EOF
