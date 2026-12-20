# 2026-11-20T22:08:10 | Measure total SASA text size across EN files
cd "/e/Carte/BB/17 - Site Leadership/Principal/en/" && total=0; for f in *.html; do n=$(awk '/<!-- SASA-1 -->/,/<!-- SASA-2 -->/' "$f" | wc -c); total=$((total+n)); done; echo $total; grep -L "SASA-1" *.html | wc -l; which python python3; ls ../ | head -30
