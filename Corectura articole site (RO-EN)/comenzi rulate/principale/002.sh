# 2026-11-20T22:08:05 | Show SASA section of example pair
cd "/e/Carte/BB/17 - Site Leadership/Principal/en/" && awk '/<!-- SASA-1 -->/,/<!-- SASA-2 -->/' the-master-of-the-world.html | head -80; echo ======; awk '/<!-- SASA-1 -->/,/<!-- SASA-2 -->/' ../ro/stapanul-lumii.html | head -80
