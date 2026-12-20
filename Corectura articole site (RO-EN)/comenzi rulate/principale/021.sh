# 2026-11-21T11:57:08 | Scan corrections and EN files for mojibake
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && grep -lE "Ã|Ä[ƒ]|È›|È™|â€|Å£|\\\\u00c3" corrections/*/*.json | head; echo ---; grep -lE "Ã.|È›|È™|â€[™œ]" "/e/Carte/BB/17 - Site Leadership/Principal/en/"*.html 2>/dev/null | head -5
