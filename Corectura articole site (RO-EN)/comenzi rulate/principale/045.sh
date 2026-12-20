# 2026-11-25T20:16:49 | Re-apply all finished batches to catch unapplied JSONs
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py $(for i in $(seq -w 1 72); do echo batch_0$i; done | sed 's/batch_0\(...\)$/batch_\1/') 2>&1 | grep -v "already changed" | grep -v "changed 0 paragraphs" | head -30
