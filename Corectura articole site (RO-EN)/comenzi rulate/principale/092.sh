# 2026-12-03T12:02:21 | Fix Michael Douglas cancer stage in EN
cd "/e/Carte/BB/17 - Site Leadership"; f=Principal/en/a-show-in-the-honor-of-life.html; grep -o ".\{0,30\}stage I.\{0,20\}" $f; [ -f backup_en_inainte_de_corectura/$(basename $f) ] || cp -p $f backup_en_inainte_de_corectura/; sed -i 's/stage I throat/stage IV throat/g' $f; grep -c "stage IV throat" $f
