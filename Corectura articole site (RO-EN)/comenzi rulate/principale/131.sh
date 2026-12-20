# 2026-12-04T00:35:02 | Verify restored spaces; read unequal analysis
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import json
from pair import *
import os
ok=0;bad=[]
for e in json.load(open('revert_spaces.json',encoding='utf-8')):
    s=read(os.path.join(RO,e['ro']))
    (ok:=ok+1) if e['new'] in s else bad.append(e['ro']+' | '+e['new'][-40:])
print(ok,'restored;',len(bad),'missing');print('\n'.join(bad))"; cat "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/tasks/b15zml5iv.output" | head -70
