# 2026-12-03T19:23:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O033

# 2026-12-03T19:23:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O033 $i; done

# 2026-12-03T19:24:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6; do python show_ro.py O033 $i; done

# 2026-12-03T19:24:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O033 $i; done

# 2026-12-03T19:24:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13 14 15; do python show_ro.py O033 $i; done

# 2026-12-03T19:24:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 16 17 18 19; do python show_ro.py O033 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o33b.txt; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o33b.txt

# 2026-12-03T19:24:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 20 21 22; do python show_ro.py O033 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o33c.txt

# 2026-12-03T19:25:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O033 && python - <<'EOF'
import json
d = {
"open-your-eyes.html":[("plămadit în","plămădit în"),("Titlul însăși","Titlul însuși"),('noțiunii de "lumină, gândind','noțiunii de "lumină", gândind'),("să-l recunosc că fiind","să-l recunosc ca fiind"),("într-o filozofiei a istoriei","într-o filozofie a istoriei"),("fiecărei imaginii","fiecărei imagini")],
"opus-destinatum.html":[("Ṣi chiar dacă","Și chiar dacă")],
"opus-spiritualis.html":[("din cand în când","din când în când")],
"ordinary-world-II.html":[("în situația de accepta","în situația de a accepta"),("a ceea devii","a ceea ce devii")],
"ordinary-world.html":[("„deja vu”, data de","„deja vu”, dată de")],
"oscilatii-in-necunoscut.html":[("pielea personajul din","pielea personajului din"),("gradul tău acceptare","gradul tău de acceptare")],
"numele-nostru-va-dainui-mai-departe.html":[("gîndeșști","gândești"),("deși vă fi acorporală","deși va fi acorporală"),("înțelepciune de depășește","înțelepciune ce depășește"),("De exemplu, observand","De exemplu, observând")],
"pact-cu-diavolul.html":[("se <u>î</u>ntâmplă","se întâmplă"),("se repozitioneaza","se repoziționează"),("de a-și stinge scopul","de a-și atinge scopul")],
"paganini-si-o-singura-coarda.html":[("fiind stă în esența","fiindcă stă în esența"),("te încadrezi numai cadre","te încadrezi numai în cadre")],
"pictura-trebuie-vazuta-printr-o-singura-fereastra.html":[("mai întii","mai întâi"),("precum și-a culorilor","precum și a culorilor"),("întrucât vă apărea","întrucât va apărea")],
"pars-pro-toto.html":[("lui Einsenstein","lui Eisenstein")],
"parteneri.html":[("Va rugam sa reveniti.","Vă rugăm să reveniți.")],
"ma-bantuie-oamenii.html":[("a purități lăuntrice","a purității lăuntrice"),("geniu ce scăpă","geniu ce scapă")],
"maestrul-desavarsit-al-compozitiei.html":[("pe care regizor rus","pe care regizorul rus"),("construită secvență.","construită secvența."),("Leadershp:","Leadership:"),("munca în echipa trebuie","munca în echipă trebuie"),("Munca în echipa este","Munca în echipă este"),("Totodată, artisții","Totodată, artiștii"),("dăruire, voința și determinare","dăruire, voință și determinare")],
"perfect-silence.html":[("de imbunatatire","de îmbunătățire"),("despre ceea te frământă","despre ceea ce te frământă"),("altul care regăsește","altul care se regăsește")],
"achitati-va-bine-sarcinile-ce-va-revin.html":[("făra să fac nici o mișcare","fără să fac nicio mișcare"),("sub nici o formă","sub nicio formă"),("Regula de baza","Regula de bază"),("de unii si de alții","de unii și de alții"),("cea mai importanta grijă","cea mai importantă grijă"),("aceea de merge","aceea de a merge"),("ceea cele ce ți se","cele ce ți se"),("o plăcere sa vezi","o plăcere să vezi"),("le vor duce la îndeplinire","le va duce la îndeplinire")],
"culoarea-personala-a-maestrului-eu.html":[("Nemulțumim, Prokofiev","Nemulțumit, Prokofiev"),("promovarea imagini de","promovarea imaginii de"),("în tine însuți daca","în tine însuți dacă"),("numai daca îl","numai dacă îl")],
"dezvoltare-personala-o-metoda-care-da-roade.html":[("este urmărea exemplului","este urmarea exemplului"),("identității de care o propunea","identității pe care o propunea"),("unei harți a","unei hărți a"),("conținutul său adevăr.","conținutul său adevărat.")],
"dezvoltare-personala-un-banut-pentru-un-oras-pierdut.html":[("Nils, năzdravanul","Nils, năzdrăvanul"),("cu crește și turnuri","cu creste și turnuri"),("proteja propriului său cod","proteja propriul său cod"),("multe bucuri,","multe bucurii,"),("om articifial","om artificial"),("asa incat","așa încât"),("care adăugă esență","care adaugă esență"),("Selma Lagerlof <em>- Minunata calatorie","Selma Lagerlöf <em>- Minunata călătorie"),("Editura Ioan Creanga","Editura Ion Creangă")],
"dezvoltare-personala-actionati-cu-incredere-si-eficienta.html":[("O crima misterioasă","O crimă misterioasă"),("un elan si un","un elan și un"),("unui spațiul privat","unui spațiu privat"),("esențiale ale revelațiilor","esențiale a revelațiilor"),("de natură aparente","de natură aparentă")],
}
out=[{"ro":k,"old":o,"new":n} for k,v in d.items() for o,n in v]
json.dump(out,open("corrections/O033/ro_fixes.json","w",encoding="utf-8"),ensure_ascii=False,indent=1)
print(len(out))
EOF
python ro_fix.py --batch corrections/O033/ro_fixes.json 2>&1 | grep -v -i "^ok" | tail -30

# 2026-12-03T19:25:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O033/ro_fixes.json 2>&1 | grep -v ": OK" | head; 

# 2026-12-03T19:25:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json,subprocess
fx=json.load(open("corrections/O033/ro_fixes.json",encoding="utf-8"))
txt="".join(subprocess.run(["python","show_ro.py","O033",str(i)],capture_output=True,text=True,encoding="utf-8").stdout for i in range(23))
bad=[f for f in fx if f["new"] not in txt or (f["old"] in txt and f["old"] not in f["new"])]
print(len(fx),"missing:",bad)
EOF

# 2026-12-03T19:26:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import json,subprocess,os
fx=json.load(open("corrections/O033/ro_fixes.json",encoding="utf-8"))
env=dict(os.environ,PYTHONIOENCODING="utf-8")
txt="".join(subprocess.run(["python","show_ro.py","O033",str(i)],capture_output=True,text=True,encoding="utf-8",env=env).stdout for i in range(23))
bad=[(f["ro"],f["old"]) for f in fx if f["new"] not in txt or (f["old"] in txt and f["old"] not in f["new"])]
print(len(fx),"missing:",bad)
EOF

# 2026-12-03T19:26:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && export PYTHONIOENCODING=utf-8; for i in $(seq 0 22); do python show_ro.py O033 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; python - <<'EOF'
import json
fx=json.load(open("corrections/O033/ro_fixes.json",encoding="utf-8"))
txt=open(r"C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt",encoding="utf-8").read()
print(len(txt))
bad=[(f["ro"],f["old"]) for f in fx if f["new"] not in txt or (f["old"] in txt and f["old"] not in f["new"])]
print("missing:",bad)
EOF

# 2026-12-03T19:26:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -c "plămădit\|plămadit" /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; grep -o "plăm.dit în" /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; file /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; head -c 300 corrections/O033/ro_fixes.json | od -c | head

# 2026-12-03T19:26:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat ro_fix.py | head -80; grep -n "def \|open(\|DIR\|path" show_ro.py | head -30

# 2026-12-03T19:26:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat show_ro.py; grep -n "RO\b\|RO =" pair.py | head; tail -5 ro_fixes.log

# 2026-12-03T19:26:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import json,os,re
from pair import RO
fx=json.load(open("corrections/O033/ro_fixes.json",encoding="utf-8"))
bad=[]
for f in fx:
    t=open(os.path.join(RO,f["ro"]),encoding="utf-8").read().replace("\r\n","\n")
    s=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S).group(1)
    if f["new"] not in s or (f["old"] in s and f["old"] not in f["new"]): bad.append((f["ro"],f["old"]))
print(len(fx),"bad:",bad)
EOF
grep -c "$(date +%Y-%m-%d)" ro_fixes.log >/dev/null; grep -c "open-your-eyes\|dezvoltare-personala-actionati" ro_fixes.log
