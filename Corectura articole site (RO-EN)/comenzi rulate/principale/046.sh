# 2026-11-25T20:17:07 | Check if any more unapplied changes remain
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py $(for i in $(seq 1 72); do printf "batch_%03d " $i; done) 2>&1 | grep -v "already changed" | grep -v "changed 0 paragraphs" | wc -l; ls corrections/batch_003 | wc -l
