# 2026-11-20T22:11:11 | Build batches and locate pilot article
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python -I extract.py && grep -l "the-master-of-the-world.html" batches/*.txt; ls batches | wc -l; head -c 600 "/e/Carte/BB/17 - Site Leadership/Principal/en/the-master-of-the-world.html" | od -c | head -3
