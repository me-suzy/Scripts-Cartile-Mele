# 2026-11-20T22:08:00 | Count EN and RO HTML files
cd "/e/Carte/BB/17 - Site Leadership/Principal/en/" && ls *.html | wc -l && ls ../ro/*.html | wc -l && grep -c "SASA" the-master-of-the-world.html && du -sh .
