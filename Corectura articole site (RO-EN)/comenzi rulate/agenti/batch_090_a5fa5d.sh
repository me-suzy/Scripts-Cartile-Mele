# 2026-11-25T20:19:19 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 && ls corrections/batch_090 2>/dev/null

# 2026-11-25T20:19:21 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && mkdir -p corrections/batch_090 && python show.py batch_090 0

# 2026-11-25T20:19:54 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 1

# 2026-11-25T20:20:19 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 2

# 2026-11-25T20:20:45 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 3

# 2026-11-26T01:12:34 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && ls corrections/batch_090 && python show.py batch_090 4

# 2026-11-26T01:13:06 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 5

# 2026-11-26T01:13:11 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && echo '{}' > corrections/batch_090/the-law-of-exposure.html.json && python show.py batch_090 6

# 2026-11-26T01:13:35 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 7

# 2026-11-26T01:14:05 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 8

# 2026-11-26T01:14:25 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 9

# 2026-11-26T01:14:58 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 10

# 2026-11-26T01:15:31 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 11

# 2026-11-26T01:15:57 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 12

# 2026-11-26T01:16:17 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 13

# 2026-11-26T01:16:37 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 14

# 2026-11-26T01:17:20 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_090 2>&1 | tail -40

# 2026-11-26T01:17:28 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_090 2>&1 | grep -iv "changed 0\|already" | head; python ro_fix.py --batch corrections/batch_090/ro_fixes.json 2>&1 | tail -45

# 2026-11-26T01:17:38 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_090 14 | grep -o "Regele vietii.\{0,40\}"

# 2026-11-26T01:17:43 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && grep -n "RO_DIR\|ro_dir\|= r\?['\"].*:" ro_fix.py | head -5

# 2026-11-26T01:17:46 | 
grep -o "Regele vie.\{0,30\}" "/e/Carte/BB/17 - Site Leadership/Principal/ro/legea-adapostului-sigur.html" | cat -A | head

# 2026-11-26T01:17:53 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && printf '[{"ro": "legea-adapostului-sigur.html", "old": "Regele vietii\\u0094sau", "new": "Regele vietii\\u0094 sau"}]' > corrections/batch_090/ro_fixes_extra.json && python ro_fix.py --batch corrections/batch_090/ro_fixes_extra.json

# 2026-11-26T01:17:57 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python -c "
import json
json.dump([{'ro':'legea-adapostului-sigur.html','old':'Regele vietii\u0094sau','new':'Regele vietii\u0094 sau'}],open('corrections/batch_090/ro_fixes_extra.json','w',encoding='utf-8'))" && python ro_fix.py --batch corrections/batch_090/ro_fixes_extra.json
