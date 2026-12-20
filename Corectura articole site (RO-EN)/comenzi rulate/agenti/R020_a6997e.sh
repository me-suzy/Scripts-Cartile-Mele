# 2026-12-03T02:02:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020; ls corrections/R020 2>/dev/null

# 2026-12-03T02:02:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 0

# 2026-12-03T02:03:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 1

# 2026-12-03T02:03:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 2

# 2026-12-03T02:03:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 3

# 2026-12-03T02:04:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 4

# 2026-12-03T02:04:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 5

# 2026-12-03T02:04:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 6

# 2026-12-03T02:04:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 7

# 2026-12-03T02:05:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 8

# 2026-12-03T02:05:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 9

# 2026-12-03T02:05:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 10

# 2026-12-03T02:05:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 11

# 2026-12-03T02:06:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 12

# 2026-12-03T02:06:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 13

# 2026-12-03T02:06:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R020 14

# 2026-12-03T02:07:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R020

# 2026-12-03T07:02:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n '/Song lyrics/,$p' INSTRUCTIONS.md

# 2026-12-03T07:02:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -60 apply.py

# 2026-12-03T07:02:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/r020_add.py" <<'EOF'
import json,sys
sys.stdout.reconfigure(encoding="utf-8")
B={it["en"]:it for it in json.load(open("batches/R020.json",encoding="utf-8"))}
def rep(fn,i,pairs):
    p=B[fn]["en_paras"][i]
    for a,b in pairs:
        assert p.count(a)==1,(fn,i,a); p=p.replace(a,b)
    return p
full={}
full["what-a-wonderful-thing-it-is-to-be-loved.html"]={
"E1":'<p class="text_obisnuit"><em>I met in the street a very poor young man who was in love. He had an old hat, threadbare clothes, holes at his elbows. His boots were full of water and his heart was full of stars.</em></p>',
"E2":'<p class="text_obisnuit"><em>What a wonderful thing it is to be loved ! There is only one thing more wonderful: to love ! The heart, passing through love, becomes heroic. It is made up of nothing but purity. It rests on nothing but what is great and lofty. No unworthy thought can sprout in it, just as nettles cannot grow on a glacier. The lofty and serene soul, untouched by the base passions and emotions, dominating the life and the shadows of this world, its follies, lies, hatreds, vanities and miseries, dwells in the blue of the sky and feels only the deep, subterranean tremors of destiny, as mountain peaks feel earthquakes.</em></p>',
"E4":'<p class="text_obisnuit"><em>Deep hearts, wise spirits, take life as God made it ! It is a long trial, an unintelligible preparation for an unknown destiny. This destiny, the true one, begins for man with the first step inside the tomb. Then something appears before his eyes and eternity begins to be glimpsed. Think of this word: eternity. The living see duration. Only the dead see eternity. Until then, love and suffer, hope and think.</em></p>',
"E5":'<p class="text_obisnuit"><em>Woe to him who has loved only bodies, forms, appearances. Death will take everything from him. He will be forgotten and will lose his immortality. Try to love souls; you will find their bodies again.</em> <span class="text_obisnuit2">*</span></p>'}
fn="what-bizarre-whim-haunts-the-soul-of-this-dying-man.html"
full[fn]={
"E1":rep(fn,1,[("and he&rsquo;d like before he dies, at least","and before he dies he&rsquo;d like at least")]),
"E3":rep(fn,3,[("- Yes. do you","- Yes. Do you"),("I know very well that she asks absolutely nothing else from  you than to continue the filial affection that you give her even now.","I know very well that he asks absolutely nothing else of you than to continue the filial affection that you give him even now."),("I who had  and expressed to Julius this desire which means my life","I who had and expressed before Julius this wish which means my life"),("promised to wear mine","promised to bear mine")]),
"E4":rep(fn,4,[("I categorically refuse any proposal  from you.","I categorically refuse any proposal on his part.")]),
"E6":rep(fn,6,[("the woman I love more than a sister","the woman I love more than a sister")]),
"E8":rep(fn,8,[("To destroy it means to destroy existence. A true crime. Banish that  thought? With helplessness. She clings","To shatter it means to shatter his existence. A true crime. Drive that thought away from him? Impossible. He clings"),("is only characteristic of children","is peculiar only to children"),("to deny a poor dying  soul the happiness","to refuse a poor soul that is about to die out the happiness"),("to go  with a smile to the next world","to depart with a smile to the next world")])}
del full[fn]["E6"]
fn="what-am-I-in-this-hopeless-world.html"
full[fn]={"E1":rep(fn,1,[("You just know what you are, loannis.","Surely you know yourself what you are, Ioannis."),("but it disturbed me even more","but they troubled me even more")])}
fn="what-exactly-limits-the-quality-of-your-influence.html"
full[fn]={"E1":rep(fn,1,[("Thus, Ludovic began","Thus, Louis began"),("the crowd apostrophized, mockingly","the crowd jeered at him mockingly"),("</em>(Brian","</em> (Brian")])}
fn="what-does-the-directors-art-consist-of.html"
full[fn]={"E1":rep(fn,1,[("They express these wishes plastically","He expresses these wishes vividly"),("Here, here it must sound","Here, it must sound"),("artistic indications","vivid indications")])}
fn="what-is-essential-remains-invisible-to-the-eye.html"
full[fn]={"E10":rep(fn,10,[("you could feel that he loved her","he felt that she was dear to him"),("It had the beauty","She had the beauty")])}
for fn,add in full.items():
    path="corrections/R020/"+fn+".json"
    d=json.load(open(path,encoding="utf-8"))
    for k,v in add.items():
        assert k not in d,(fn,k); d[k]=v
    json.dump(d,open(path,"w",encoding="utf-8"),ensure_ascii=False,indent=0)
    print(fn,list(add))
EOF
python -I "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/r020_add.py"

# 2026-12-03T07:02:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python apply.py R020 && python ro_fix.py --batch corrections/R020/ro_fixes.json
