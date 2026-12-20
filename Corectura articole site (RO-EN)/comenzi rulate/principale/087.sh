# 2026-12-03T07:03:05 | Fix Gérard Leleu name in EN
cd "/e/Carte/BB/17 - Site Leadership"; f=Principal/en/what-bizarre-whim-haunts-the-soul-of-this-dying-man.html; [ -f backup_en_inainte_de_corectura/$(basename $f) ] || cp -p $f backup_en_inainte_de_corectura/; sed -i 's/Gerard Lele\b/G\&eacute;rard Leleu/g' $f; grep -o "G[^ ]*rard Lele[u]*" $f | sort | uniq -c
