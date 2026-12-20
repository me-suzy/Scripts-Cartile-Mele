# 2026-12-03T02:02:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 && ls corrections/R018 2>/dev/null

# 2026-12-03T02:02:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 0

# 2026-12-03T02:02:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections | head; ls corrections/R017 2>/dev/null | head -3; cat corrections/R017/ro_fixes.json 2>/dev/null | head -5; python show.py R018 1

# 2026-12-03T02:03:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 2

# 2026-12-03T02:03:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 3

# 2026-12-03T02:03:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 4

# 2026-12-03T02:04:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 5

# 2026-12-03T02:04:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 6

# 2026-12-03T02:04:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 7

# 2026-12-03T02:05:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 8

# 2026-12-03T02:05:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 9

# 2026-12-03T02:05:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 10

# 2026-12-03T02:05:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && echo '{}' > corrections/R018/umbra-non-vincit-fatum.html.json && python show.py R018 11

# 2026-12-03T02:05:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 12

# 2026-12-03T02:06:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 13

# 2026-12-03T02:06:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R018 14

# 2026-12-03T02:07:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R018

# 2026-12-03T02:07:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/R018/ro_fixes.json
