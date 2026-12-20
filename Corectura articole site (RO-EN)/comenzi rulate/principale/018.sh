# 2026-11-21T02:11:45 | Re-apply finished batches with line-ending fix
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python apply.py batch_001 batch_002 batch_004 batch_005 batch_006 batch_007 batch_008 batch_009 batch_010 2>&1 | grep -v "already changed" | grep -v "changed 0 paragraphs"
