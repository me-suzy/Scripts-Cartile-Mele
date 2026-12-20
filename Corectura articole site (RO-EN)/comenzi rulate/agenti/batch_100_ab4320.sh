# 2026-11-26T06:12:35 | List batch articles and existing corrections
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 && ls corrections/batch_100 2>/dev/null

# 2026-11-26T06:12:39 | Show existing RO fixes and article 1
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && cat corrections/batch_100/ro_fixes.json; echo; python show.py batch_100 1

# 2026-11-26T06:13:06 | Show article 2
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 2

# 2026-11-26T06:13:27 | Show article 3
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 3

# 2026-11-26T06:13:50 | Show article 4
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 4

# 2026-11-26T06:14:11 | Show article 5
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 5

# 2026-11-26T06:14:35 | Show article 6
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 6

# 2026-11-26T06:14:55 | Show article 7
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 7

# 2026-11-26T06:15:25 | Show article 8
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 8

# 2026-11-26T06:15:55 | Show article 9
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 9

# 2026-11-26T06:16:22 | Show article 10
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 10

# 2026-11-26T06:16:51 | Show article 11
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 11

# 2026-11-26T06:16:58 | Show article 12
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 12

# 2026-11-26T06:17:24 | Show article 13
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_100 13

# 2026-11-26T06:18:02 | Write RO fixes and apply EN corrections
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && cp corrections/batch_100/ro_fixes.json /tmp/ro_old_100.json 2>/dev/null; python - <<'EOF'
import json
p='corrections/batch_100/ro_fixes.json'
old=json.load(open(p,encoding='utf-8'))
new=[
("unicul-vinovat-in-intamplarea-ce-i-a-fost-fatala.html","eventuale decăderii definitive","eventuale decăderi definitive"),
("unitatea-organica-dintre-forma-si-continut.html","drumul cunoasterii","drumul cunoașterii"),
("unitatea-organica-dintre-forma-si-continut.html","observării unei realității","observării unei realități"),
("unitatea-organica-dintre-forma-si-continut.html","elemente noi creație","elemente noi de creație"),
("unitatea-organica-dintre-forma-si-continut.html","care nu modifica valoarea","care nu modifică valoarea"),
("unitatea-organica-dintre-forma-si-continut.html","atunci cand \"forma\"","atunci când \"forma\""),
("unitatea-organica-dintre-forma-si-continut.html","dintre forma și conținut </span>","dintre formă și conținut </span>"),
("semnatura-originala-a-artistului.html","cele mai variante aspecte","cele mai variate aspecte"),
("semnatura-originala-a-artistului.html","Apectul acesta","Aspectul acesta"),
("semnatura-originala-a-artistului.html","în corelație înțelesurile","în corelație cu înțelesurile"),
("versiunea-originala-a-unei-creatii-abracadabrante.html","uneori aceatea implică","uneori acestea implică"),
("revarsarile-nelinistilor-creatoare.html","fertil de transmitere unei","fertil de transmitere a unei"),
("revarsarile-nelinistilor-creatoare.html","punctul de vedere a liderului","punctul de vedere al liderului"),
("durerea-imperfectiunii-maiestriei.html","pe care o încă o mai practica","pe care încă o mai practica"),
("durerea-imperfectiunii-maiestriei.html","în special a artiștilor, constă","în special ale artiștilor, constau"),
("durerea-imperfectiunii-maiestriei.html","deschiși la mine și spirit","deschiși la minte și spirit"),
("durerea-imperfectiunii-maiestriei.html","ahtiat dupa perfecțiunea","ahtiat după perfecțiunea"),
("durerea-imperfectiunii-maiestriei.html","i-au produs și i-au accentuat","i-a produs și i-a accentuat"),
("durerea-imperfectiunii-maiestriei.html","să-ți menții în poziția","să te menții în poziția"),
("durerea-imperfectiunii-maiestriei.html","gestionare al activului","gestionare a activului"),
("durerea-imperfectiunii-maiestriei.html","ne evaluam pe noi","ne evaluăm pe noi"),
("durerea-care-priveste-spre-stele.html","de la “nonsen\"","de la “nonsens\""),
("durerea-care-priveste-spre-stele.html","binecuvântarea de trăi","binecuvântarea de a trăi"),
("durerea-care-priveste-spre-stele.html","pentru că ei să se aprecieze","pentru ca ei să se aprecieze"),
("durerea-care-priveste-spre-stele.html","pentru că ei să se simtă","pentru ca ei să se simtă"),
("durerea-care-priveste-spre-stele.html","ascunse a personalității","ascunse ale personalității"),
("tabloul-in-care-ti-am-imortalizat-portretul.html","orientată spre experienta privirii în tine însuti","orientată spre experiența privirii în tine însuți"),
("pilda-dreptei-credinte-a-lui-david.html","momentul ca praștia trebuie să-și facă","momentul ca praștia să-și facă"),
("pilda-dreptei-credinte-a-lui-david.html","înzestrat o anumită forță","înzestrat cu o anumită forță"),
("pilda-dreptei-credinte-a-lui-david.html","va trebi să fiu","va trebui să fiu"),
("pilda-dreptei-credinte-a-lui-david.html","ordinea, perseverență, voința","ordinea, perseverența, voința"),
("pilda-dreptei-credinte-a-lui-david.html","controlate cu ușurință de ajutorul instrumentelor de care dispuni","controlate cu ușurință cu ajutorul instrumentelor de care dispui"),
("pilda-dreptei-credinte-a-lui-david.html","credință este om care","credință este un om care"),
("pilda-dreptei-credinte-a-lui-david.html","invadând un terioriu","invadând un teritoriu"),
("pilda-dreptei-credinte-a-lui-david.html","minciuna si cu reaua","minciuna și cu reaua"),
("patima-omului-de-gheata.html","simți un fel rană","simți un fel de rană"),
("patima-omului-de-gheata.html","\"în vacanță, el și-a","\"în vacanță\", el și-a"),
("patima-omului-de-gheata.html","să atingi la acel nivel","să atingi acel nivel"),
("furia-patimasa-a-sufletelor-oarbe.html","spus micuțul savoiard","spuse micuțul savoiard"),
("furia-patimasa-a-sufletelor-oarbe.html","provocatori și puternic","provocator și puternic"),
("furia-patimasa-a-sufletelor-oarbe.html","pentru literatura si arta","pentru literatură și artă"),
]
json.dump(old+[{"ro":a,"old":b,"new":c} for a,b,c in new],open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
EOF
python apply.py batch_100

# 2026-11-26T06:18:06 | Apply Romanian typo fixes
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ro_fix.py --batch corrections/batch_100/ro_fixes.json
