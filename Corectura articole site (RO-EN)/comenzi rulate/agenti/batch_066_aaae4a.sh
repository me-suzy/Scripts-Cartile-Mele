# 2026-11-25T09:01:49 | List batch articles
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066; ls corrections/batch_066 2>/dev/null

# 2026-11-25T09:01:52 | Show article 0
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066 0

# 2026-11-25T09:02:10 | Show article 1
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066 1

# 2026-11-25T09:02:28 | Show article 2
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066 2

# 2026-11-25T09:02:47 | Show article 3
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066 3

# 2026-11-25T09:03:08 | Show article 4
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066 4

# 2026-11-25T09:04:43 | Dump article 5 to file
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_066 5 > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr/b066_5.txt; wc -l -c b066_5.txt; grep -n "^--- EN" b066_5.txt

# 2026-11-25T15:24:34 | Show article 6
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && ls corrections/batch_066; python show.py batch_066 6

# 2026-11-25T15:24:38 | Write empty JSON and apply batch
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && echo '{}' > corrections/batch_066/the-book-that-fire-cannot-touch.html.json && python apply.py batch_066
