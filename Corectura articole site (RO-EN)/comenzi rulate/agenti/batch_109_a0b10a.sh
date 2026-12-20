# 2026-11-26T06:17:19 | List batch articles and existing corrections
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 && ls corrections/batch_109 2>/dev/null

# 2026-11-26T06:17:21 | Show article 0
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 0

# 2026-11-26T06:17:57 | Show article 1
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 1

# 2026-11-26T06:18:15 | Show article 2
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 2

# 2026-11-26T06:18:41 | Show article 3
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 3

# 2026-11-26T06:18:46 | Write empty JSON for article 3, show article 4
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && echo '{}' > corrections/batch_109/the-role-of-memory-in-understanding-dreams.html.json && python show.py batch_109 4

# 2026-11-26T06:19:12 | Show article 5
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 5

# 2026-11-26T06:19:33 | Show article 6
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 6

# 2026-11-26T11:29:40 | Show article 7
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 7

# 2026-11-26T11:30:19 | Replace sky with heaven, show article 8
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr/corrections/batch_109" && sed -i 's/your \\"sky\\"/your \\"heaven\\"/; s/The sky symbolizes/Heaven symbolizes/; s/\\"you lose your sky\\"/\\"you lose your heaven\\"/; s/lost his sky/lost his heaven/' the-sadness-of-an-angel-who-has-lost-heaven.html.json && grep -c sky the-sadness-of-an-angel-who-has-lost-heaven.html.json; cd .. && cd .. && python show.py batch_109 8

# 2026-11-26T11:30:49 | Show article 9
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 9

# 2026-11-26T11:31:13 | Show article 10
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 10

# 2026-11-26T11:31:34 | Show article 11
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 11

# 2026-11-26T11:32:00 | Show article 12
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 12

# 2026-11-26T11:32:21 | Show article 13
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_109 13

# 2026-11-26T11:32:33 | Apply corrections for batch_109
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_109

# 2026-11-26T11:32:54 | Apply Romanian typo fixes
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ro_fix.py --batch corrections/batch_109/ro_fixes.json
