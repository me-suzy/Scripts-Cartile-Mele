# 2026-11-20T22:11:26 | Show EN paragraph indices of pilot article
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && awk '/##### ARTICLE en=the-master-of-the-world.html/,/^$/' batches/batch_095.txt | grep -o "^E[0-9]*: .\{0,70\}"
