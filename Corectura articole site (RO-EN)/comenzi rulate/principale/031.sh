# 2026-11-25T09:01:17 | Locate self-link inside article body
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && f=significant-words-spoken-from-the-perspective-of-a-leaf-II.html; awk '/<!-- SASA-1 -->/,/<!-- SASA-2 -->/' $f | grep -n "leaf-II.html" | cut -c1-300
