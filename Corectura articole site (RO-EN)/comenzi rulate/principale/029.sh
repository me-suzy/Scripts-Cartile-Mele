# 2026-11-25T09:01:05 | Apply skipped E16 fix by hand
cd "/e/Carte/BB/17 - Site Leadership" && f=Principal/en/qui-spectat-non-regit.html; [ -f backup_en_inainte_de_corectura/qui-spectat-non-regit.html ] || cp -p "$f" backup_en_inainte_de_corectura/; sed -i '473s/“Walk straight and/“Let him walk straight and/' "$f" && sed -n 473p "$f" | cut -c1-90
