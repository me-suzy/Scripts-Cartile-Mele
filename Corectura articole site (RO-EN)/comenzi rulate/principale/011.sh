# 2026-11-20T22:14:22 | Unwrap pilot JSON and re-test apply
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python -c "
import json;p='corrections/batch_095/the-master-of-the-world.html.json';d=json.load(open(p,encoding='utf-8'));json.dump(d['the-master-of-the-world.html'],open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)" && python apply.py batch_095 | head -3 && python show.py batch_001 | head -3
