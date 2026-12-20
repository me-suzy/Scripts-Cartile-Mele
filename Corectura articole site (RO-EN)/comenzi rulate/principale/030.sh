# 2026-11-25T09:01:11 | Inspect self-link in leaf-II article
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o 'href="[^"]*significant-words[^"]*"' significant-words-spoken-from-the-perspective-of-a-leaf-II.html | sort | uniq -c; ls significant-words-spoken-from-the-perspective-of-a-leaf*.html
