# 2026-11-21T02:10:03 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 && ls corrections/batch_011 2>/dev/null

# 2026-11-21T02:10:07 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 0

# 2026-11-21T02:10:27 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 1

# 2026-11-21T02:10:52 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 2

# 2026-11-21T02:11:22 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 3

# 2026-11-21T02:11:46 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 4

# 2026-11-21T02:12:05 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 5

# 2026-11-21T02:12:32 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 6

# 2026-11-21T06:52:13 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 7

# 2026-11-21T06:52:30 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 8

# 2026-11-21T06:52:49 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 9

# 2026-11-21T06:53:14 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 10

# 2026-11-21T06:53:36 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 11

# 2026-11-21T06:54:03 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 12

# 2026-11-21T06:54:21 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 13

# 2026-11-21T06:54:41 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_011 14

# 2026-11-21T06:55:03 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_011

# 2026-11-21T06:55:08 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && cat apply.py | head -80

# 2026-11-21T06:55:23 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
import json
p="corrections/batch_011/an-extension-of-the-gaze-captured-in-images.html.json"
d=json.load(open(p,encoding="utf-8"))
e4=d.pop("E4")
e8='<p class="text_obisnuit2">How do you shape the composition, style and meaning of a narrative frame so that the fragments of reality left in memory contribute to outlining an expression of inner reconciliation?</p>'
# E4 and E8 had identical old text; apply.py replaces the first occurrence, so the keys are swapped on purpose
n={"E8":e4,"E4":e8}; n.update(d)
json.dump(n,open(p,"w",encoding="utf-8"),ensure_ascii=False,indent=0)
EOF
python apply.py batch_011 2>&1 | grep -v "already changed"; python show.py batch_011 4 | grep -E "^E(4|8):"

# 2026-11-21T06:55:31 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
import json
p="corrections/batch_011/an-extension-of-the-gaze-captured-in-images.html.json"
d=json.load(open(p,encoding="utf-8"))
e4=d.pop("E8"); d.pop("E4")
n={"E4":e4}; n.update(d)
json.dump(n,open(p,"w",encoding="utf-8"),ensure_ascii=False,indent=0)
print(n["E4"])
EOF
