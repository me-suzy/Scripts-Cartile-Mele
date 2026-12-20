# 2026-11-21T02:09:56 | Spot-check batch_010 changes
cd "/e/Carte/BB/17 - Site Leadership" && diff backup_en_inainte_de_corectura/adelante.html Principal/en/adelante.html | grep "^[<>]" | grep -vc "<p class"; diff backup_en_inainte_de_corectura/ameno.html Principal/en/ameno.html | grep "^>" | head -2 | cut -c1-250
