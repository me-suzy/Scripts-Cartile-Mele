# 2026-12-04T00:21:55 | Fix inelagabile; locate naraționale
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py ochii-mei-vad-lucruri-pe-care-tu-nu-le-vezi.html "inelagabile" "inegalabile"; grep -l "naraționale" "/e/Carte/BB/17 - Site Leadership/Principal/ro/"*.html | xargs -n1 basename
