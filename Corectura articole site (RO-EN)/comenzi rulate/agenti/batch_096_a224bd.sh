# 2026-11-26T06:12:35 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 && ls corrections/batch_096 2>/dev/null

# 2026-11-26T06:12:39 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && cat corrections/batch_096/ro_fixes.json; echo; python show.py batch_096 6

# 2026-11-26T06:13:00 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 7

# 2026-11-26T06:13:23 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 8

# 2026-11-26T06:13:46 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 9

# 2026-11-26T06:14:17 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 10

# 2026-11-26T06:14:56 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 11

# 2026-11-26T06:15:28 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_096 12

# 2026-11-26T06:15:56 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python - <<'EOF'
import json
p='corrections/batch_096/ro_fixes.json'
d=json.load(open(p,encoding='utf-8'))
new=[
("sensul-omului-intr-un-vis-numit-realitate.html","care m-a impresionant","care m-a impresionat"),
("sensul-omului-intr-un-vis-numit-realitate.html","de natura intelectuală","de natură intelectuală"),
("sensul-omului-intr-un-vis-numit-realitate.html","exista opere de artă","există opere de artă"),
("sensul-omului-intr-un-vis-numit-realitate.html","Cumva, imi lipsește","Cumva, îmi lipsește"),
("sensul-omului-intr-un-vis-numit-realitate.html","cu cea spiritelor sublime","cu cea a spiritelor sublime"),
("sensul-omului-intr-un-vis-numit-realitate.html","aș dori că domnia ta","aș dori ca domnia ta"),
("sensul-omului-intr-un-vis-numit-realitate.html","latură a firi sale","latură a firii sale"),
("sensul-omului-intr-un-vis-numit-realitate.html","nesecatuită","nesecătuită"),
("calauza-mecanicului.html","Iți cultivi","Îți cultivi"),
("calauza-mecanicului.html","de a-ti supune","de a-ți supune"),
("calauza-mecanicului.html","să-ti clădești","să-ți clădești"),
("locul-de-intalnire-al-capodoperelor-muncii-omenesti.html","unui adevarat creator","unui adevărat creator"),
("locul-de-intalnire-al-capodoperelor-muncii-omenesti.html","a-și pune mulțime de","a-și pune o mulțime de"),
("locul-de-intalnire-al-capodoperelor-muncii-omenesti.html","te plasezi in ipostaza","te plasezi în ipostaza"),
("memoriile-unei-vieti-care-se-repeta.html","mereu interesant de vizualizarea","mereu interesat de vizualizarea"),
("memoriile-unei-vieti-care-se-repeta.html","și al aerului curat","și a aerului curat"),
("memoriile-unei-vieti-care-se-repeta.html","ca atribuit al sufletului","ca atribut al sufletului"),
("memoriile-unei-vieti-care-se-repeta.html","este însăși mesajul","este însuși mesajul"),
("memoriile-unei-vieti-care-se-repeta.html","chiar dacă însăși spinii","chiar dacă înșiși spinii"),
("memoria-unei-gandiri-prafuite.html","CV-ul domului profesor","CV-ul domnului profesor"),
("memoria-unei-gandiri-prafuite.html","iese în evidentă","iese în evidență"),
("memoria-unei-gandiri-prafuite.html","și alții profesori","și alți profesori"),
("memoria-unei-gandiri-prafuite.html","spiritul inventiv, regulelor","spiritul inventiv, regulilor"),
("memoria-unei-gandiri-prafuite.html","de la alți,","de la alții,"),
("memoria-unei-gandiri-prafuite.html","bubuitul tunurile","bubuitul tunurilor"),
("memoria-unei-gandiri-prafuite.html","din cauza plagiarii","din cauza plagierii"),
("amintirea-unui-trandafir-se-priveste-in-alta-infatisare.html","Sunt acelasi om","Sunt același om"),
("amintirea-unui-trandafir-se-priveste-in-alta-infatisare.html","unei realitati care nu apartine","unei realități care nu aparține"),
("amintirea-unui-trandafir-se-priveste-in-alta-infatisare.html","știe transpună","știe să transpună"),
("amintirea-unui-trandafir-se-priveste-in-alta-infatisare.html","Movement în stillness","Movement in stillness"),
("creatia-mentala-a-unui-spirit-nemarginit.html","într-un sigur punct","într-un singur punct"),
("creatia-mentala-a-unui-spirit-nemarginit.html","frumos său urât","frumos sau urât"),
]
have={(x['ro'],x['old']) for x in d}
for r,o,n in new:
    if (r,o) not in have: d.append({"ro":r,"old":o,"new":n})
json.dump(d,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
EOF
python apply.py batch_096

# 2026-11-26T06:16:00 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ro_fix.py --batch corrections/batch_096/ro_fixes.json
