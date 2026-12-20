# 2026-12-02T21:19:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004; ls corrections/R004 2>/dev/null

# 2026-12-02T21:19:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 0

# 2026-12-02T21:20:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat ro_fix.py | head -80; ls corrections | head

# 2026-12-02T21:20:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections" && ls R001 | head -3; cat R001/ro_fixes.json 2>/dev/null | head -5

# 2026-12-02T21:20:28 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 1

# 2026-12-02T21:20:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 2

# 2026-12-02T21:20:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 3

# 2026-12-02T21:21:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 4

# 2026-12-02T21:21:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 5

# 2026-12-02T21:21:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 6

# 2026-12-02T21:22:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 7

# 2026-12-02T21:22:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 8

# 2026-12-02T21:23:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 9

# 2026-12-02T21:23:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 10

# 2026-12-02T21:24:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 11

# 2026-12-02T21:24:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 12

# 2026-12-02T21:24:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 13

# 2026-12-02T21:25:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R004 14

# 2026-12-02T21:25:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/R004/ro_fixes.json <<'EOF'
[
{"ro": "stigmatul-celor-haraziti-osandei.html", "old": "se lăsă, fără", "new": "se lasă, fără"},
{"ro": "stigmatul-celor-haraziti-osandei.html", "old": "diferentiatoare", "new": "diferențiatoare"},
{"ro": "stigmatul-celor-haraziti-osandei.html", "old": "<em>Pacem în obscuritas invenio !", "new": "<em>Pacem in obscuritas invenio !"},
{"ro": "stigmatul-celor-haraziti-osandei.html", "old": "<em>Pacem în obscuritas invenio</em>", "new": "<em>Pacem in obscuritas invenio</em>"},
{"ro": "piatra-cedeaza-locul-cerului.html", "old": "Ni se tăie respirația", "new": "Ni se taie respirația"},
{"ro": "piatra-cedeaza-locul-cerului.html", "old": "se înălță", "new": "se înalță"},
{"ro": "povestea-devine-sangele-celui-ce-scrie.html", "old": "Ce s-a intamplat?", "new": "Ce s-a întâmplat?"},
{"ro": "povestea-devine-sangele-celui-ce-scrie.html", "old": "Leonardo DaVinci", "new": "Leonardo da Vinci"},
{"ro": "povestea-unei-perpetue-deveniri.html", "old": "Cel mai pătrunzători", "new": "Cei mai pătrunzători"},
{"ro": "povestea-statuii-de-marmura-si-a-placii-de-marmura.html", "old": "Placa marmură:", "new": "Placa de marmură:"},
{"ro": "greva-este-octombrie-in-cinematografie.html", "old": "Mănăstirii Strasnii", "new": "Mănăstirii Strastnoi"},
{"ro": "greva-este-octombrie-in-cinematografie.html", "old": "Analizorul al narațiunii", "new": "Analizorul narațiunii"},
{"ro": "lupta-pentru-un-motiv-de-indoiala.html", "old": "descoperii mele", "new": "descoperirii mele"},
{"ro": "lupta-pentru-un-motiv-de-indoiala.html", "old": "într-un un lider", "new": "într-un lider"},
{"ro": "lupta-pentru-un-motiv-de-indoiala.html", "old": "le fel de performanța", "new": "la fel de performantă"},
{"ro": "zbuciumul-sufletelor-tenace-II.html", "old": "de sine însuți", "new": "de sine însuși"},
{"ro": "zbuciumul-sufletelor-tenace-II.html", "old": "trăirilor și gândurilor sale", "new": "trăirilor și gândurilor tale"},
{"ro": "zbuciumul-sufletelor-tenace-III.html", "old": "Asta ar înseamnă", "new": "Asta ar însemna"},
{"ro": "zbuciumul-sufletelor-tenace-III.html", "old": "Ca lider ar de ales", "new": "Ca lider ai de ales"},
{"ro": "zbuciumul-sufletelor-tenace-III.html", "old": "ți-a făurit-o", "new": "ți-ai făurit-o"},
{"ro": "zbuciumul-sufletelor-tenace.html", "old": "în privința sentimentul tău", "new": "în privința sentimentului tău"},
{"ro": "zbuciumul-sufletelor-tenace.html", "old": "Calcularea scenariilor negative pot", "new": "Calcularea scenariilor negative poate"},
{"ro": "elevul-trebuie-sa-plece.html", "old": "Zenaida Reich", "new": "Zinaida Reich"},
{"ro": "elevul-trebuie-sa-plece.html", "old": "părinte Rusten", "new": "părinte Rustam"},
{"ro": "elevul-trebuie-sa-plece.html", "old": "o dorință lui Meyerhold", "new": "o dorință a lui Meyerhold"},
{"ro": "sublimul-maiestriei.html", "old": "imaginației, sale vede", "new": "imaginației sale, vede"},
{"ro": "sublimul-maiestriei.html", "old": "cele mai proeminențe nuanțe", "new": "cele mai proeminente nuanțe"},
{"ro": "sublimul-maiestriei.html", "old": "atât să important", "new": "atât de important"},
{"ro": "sublimul-maiestriei.html", "old": "cei mai mult ani", "new": "cei mai mulți ani"},
{"ro": "idealul-suprem.html", "old": "cat voi putea", "new": "cât voi putea"},
{"ro": "idealul-suprem.html", "old": "regretul ca și-a", "new": "regretul că și-a"},
{"ro": "idealul-suprem.html", "old": "se dezvoltă in timp", "new": "se dezvoltă în timp"},
{"ro": "idealul-suprem.html", "old": "În secolul 16, vestitul", "new": "În secolul 18, vestitul"},
{"ro": "impulsul-suprem-al-vointei-inimii.html", "old": "într-o sigură explozie", "new": "într-o singură explozie"},
{"ro": "impulsul-suprem-al-vointei-inimii.html", "old": "dovada continuități de", "new": "dovada continuității de"},
{"ro": "impulsul-suprem-al-vointei-inimii.html", "old": "modul în câte te", "new": "modul în care te"},
{"ro": "impulsul-suprem-al-vointei-inimii.html", "old": "fizicianul Oliver", "new": "medicul Oliver"}
]
EOF
python apply.py R004

# 2026-12-03T02:02:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections/R004 | wc -l && python ro_fix.py --batch corrections/R004/ro_fixes.json
