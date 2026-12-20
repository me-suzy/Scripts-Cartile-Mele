# 2026-11-25T20:15:30 | List batch articles and existing corrections
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_081; ls corrections/batch_081 2>/dev/null

# 2026-11-25T20:15:32 | Show article 3
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_081 3; ls corrections/batch_081/ro_fixes.json 2>/dev/null && cat corrections/batch_081/ro_fixes.json

# 2026-11-25T20:15:36 | Dump articles to scratch files
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && mkdir -p /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/b81 && for i in $(seq 3 15); do python show.py batch_081 $i > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/b81/a$i.txt 2>&1; done; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/b5575cfe-07cd-428a-8a20-49b3b035d093/scratchpad/b81/*

# 2026-11-25T20:19:49 | Apply EN corrections
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_081 2>&1 | tail -60

# 2026-11-25T20:19:53 | Apply Romanian typo fixes
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ro_fix.py --batch corrections/batch_081/ro_fixes.json 2>&1 | tail -40
