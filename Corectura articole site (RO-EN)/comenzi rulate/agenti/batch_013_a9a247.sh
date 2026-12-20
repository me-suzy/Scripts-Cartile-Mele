# 2026-11-21T02:10:21 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_013 && ls corrections/batch_013 2>/dev/null

# 2026-11-21T02:10:24 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_013 0

# 2026-11-21T02:11:05 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && ls; mkdir -p corrections/batch_013; head -50 apply.py

# 2026-11-21T02:11:12 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad" && mkdir -p b13 && cat > b13/mk.py <<'EOF'
import json, re, os, sys
C = r"C:\Users\necul\AppData\Local\Temp\claude\571f1e1e614cb40e\af976ad3-0c56-414d-a9e1-130b568ce10c\scratchpad\corr"
B = json.load(open(os.path.join(C, "batches", "batch_013.json"), encoding="utf-8"))
def save(fn, d):
    it = [x for x in B if x["en"] == fn][0]
    out = {}
    for k, inner in d.items():
        old = it["en_paras"][k]
        tag = re.match(r"<p\b[^>]*>", old).group(0)
        out["E%d" % k] = tag + inner + "</p>"
    p = os.path.join(C, "corrections", "batch_013", fn + ".json")
    json.dump(out, open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(fn, len(out))
EOF
echo ok

# 2026-11-21T02:11:38 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && cat > a0.py <<'EOF'
from mk import save
save("aphorisms-and-well-polished-opinions-III.html", {
2: "The artist can expand his art on only one condition: that he possess the science of construction and composition.",
5: "He who only knows how to play rough and keep the fight going will never receive a caress.",
9: "The man who cannot reinvent science or mold it exclusively to his own will, will never acquire mastery.",
10: "When the world stops thinking about money, then it will understand everything. And it will have everything.",
12: "Above all, seek to master, better than anyone else, the science that suits you.",
13: "The winner is not the one who obtains only a small part of a whole. It is the one who acquires, through his own strength, the science of encompassing the whole and reinventing it brilliantly.",
16: "Do not wish to join the ranks of the best. Never compare yourself to the strongest. Always be far above them! Remember that no matter how strong the lion or the tiger may be, the eagle is always up high, far above them.",
17: "Secrets are revealed only to the few who have sweated for many years in a row in search of them.",
18: "Be strong through understanding. Be good through excellence. Be yourself.",
19: "Professionals create something new and viable every day. Amateurs do nothing but repeat the recipes and labels of original creations.",
23: "Alchemy can only be performed in the dark. Because darkness hides a very small light. And precisely that small light is the essence.",
24: "There is not just one universe, nor several universes. Only infinity!",
29: "The number of those running with you does not matter. What matters is only the most persevering of them, the one who holds out until the end of the race.",
31: "It is in vain that you are the best, if you do not have the very best.",
33: "The alchemy formula in brief: believe before you know!",
34: "What matters most is who you are before you become SOMEONE.",
36: "Always do only what you love. Do only what your talent asks of you.",
38: "Alchemy is only the science of the masters. Pick up a shard of glass, boil it for two hours, sprinkle a little moonlight over it, hang it from a sunbeam, and you will get a diamond.",
44: "Never envy others. Do everything you can to make others admire you enormously.",
45: "A future performer begins his journey to excellence starting from the status of &quot;narrow-minded&quot;. And he perfects his formation until he surpasses all those ennobled with the status of &quot;Super Brand&quot;.",
46: "The hard part is not creating a new life script. The hard part is the way you perform it.",
47: "Too many rush to find a job. Too few direct their efforts towards achieving excellence.",
49: "If you want to receive something, learn to give of yourself first. If you have already given, learn to wait to receive. Don't endure time, cross it. Is it your turn to take a brave step forward? Do you expect to receive something without giving anything of yourself?",
50: "The most difficult constant in life is: synchronizing with yourself, with the things you want to change, with the loved ones around you.",
52: "Train ten hours a day, for six or seven years, on a single skill, and you will end up controlling it better than anyone. Rest assured that 99% of those aspiring to the status of performer do not even start the training, or do not carry it through to the end.",
53: "Perfection means penetrating deep into the most real unknown of all unknowns, and discovering the highest light within you.",
54: "The unknown is the most important constant of performance.",
61: "Talent and Passion &ndash; two twin brothers who get along wonderfully in their own language.",
63: "What matters is not knowing everything. What matters is knowing one thing that no one else knows.",
67: "There are no people of genius in this world. There are only two constants: &quot;CAN&quot; and &quot;CAN'T&quot;.",
71: "It is one thing to be good in a field of activity. It is quite another to be excellent in a field of activity. Being good means being in a circle alongside thousands or millions like you. But being excellent means being the one who spins the circle.",
73: "In my heart lies your dear gaze. Come on, relax, live in the moment, and leave everything else aside, forget about it by ignoring it. That's about all I know. Oh, I almost wrote you a novel in the last 2 minutes. If you were here at the pool with me, you would have gotten over all the elements immediately. It's called &quot;redirecting attention to beauty.&quot; Look what wonders water does... ",
74: "A great many people grope like blind men in the dark, and holding a candle in their hand they think they are lighting a way. This is how false prophets who think they are saints behave.",
75: "Don't be a stranger to gazes turned in other directions, built on the principle of mirroring in the symmetry of appearances. What you look at is not always what you want to find.",
79: "While you wait for something to happen on its own, others have already taken 10 steps forward. Change doesn't wait for you to decide the right time, because the time will never be right.",
80: "What matters is the person who brings change, not those who wait for things to happen on their own. Change does not schedule chance. ",
81: "No one embraces technology more than a man of science. The one who embraces wider horizons is the one who has traveled the distance from earth to heaven.",
83: "&quot;It is easier for a camel to go through the eye of a needle than for a rich man to enter the Kingdom of Heaven.&quot; Science (the Great Kingdom) does not need material comfort to generate the acceleration of progress.",
87: "Don't play with fire if you don't feel capable of burning like a flame. High temperatures are triggered by consuming flames that burn so fiercely.",
88: "The secret on the spiritual plane is to be surrounded by a magical halo. If you don't know how to transpose yourself into a magic number, neither intelligence nor chance will be able to help you.",
92: "Never excel where everyone excels. Instead, excel only where you are unique, without equal.",
94: "What matters is the one who takes science to a higher level. The universe is a fullness of science, filled with the faith of those who build pyramids.",
97: "Every week, bring something into the field of science. At the end of the year, thousands of people will use your resources to further pursue the commitment made to science, which makes your brand unique and valuable.",
98: "To those who have a website, I suggest translating the content of all their articles into at least one foreign language! And even if you don't know a foreign language very well, you can turn to translators. There is no excuse for not translating!",
114: "By the end of the year, in the next two months, so much will change in the field of science. Thousands of computer codes, thousands of ideas, thousands of applications will appear (or improve) in this short time, all over the world. The Internet gives the measure of change!",
116: "Some change the world, others are simply carried by the current of change, without being able to change anything. There are, therefore, people of innovation, and people of mindless staring. Which category do you belong to?",
120: "Colors are manifestations of painting, valid along the line of a life that never exhausts its mysteries.",
121: "The paradox of crude pretensions: &ldquo;To pass yourself off as a great scholar, and yet reach the last stage of old age without having learned what Science is.&rdquo;",
122: "Some are prone to move ahead, others are prone to fall behind. Some stay in the road, instead of making a road for themselves&hellip; that is, they don&rsquo;t even walk. And this is a choice&hellip; to exist is an option, to live is also an option&hellip; don&rsquo;t judge, just observe and accept ! Some walk at their normal pace, without being judged by one or another; each walks his own path, which no one else can walk.",
125: "When you want to harm someone, make sure that God does not know your plans. Otherwise, the wheel can turn in a way you don&rsquo;t imagine. And since God knows your plans before you even imagine them&hellip; it&rsquo;s only a matter of time, not of certainty.",
127: "The small will become completely insignificant, the great will rise higher and higher.",
128: "This year many old people will leave us, and we don't know if they still have time to correct what they did wrong. What is certain is that young people will grow a year younger. Amen.",
130: "General knowledge is not for creators. The creator knows only one thing: I have only one talent, I stick only to it, and the rest does not matter.",
132: "Run as well as you can! And when you no longer can, keep going a little more. But never, never, never give up.",
133: "As a friend said today: the runner is like an eagle's feather, torn away by the wind, carried aimlessly...",
134: "The world does not wait for those who stand still. The world moves according to those who move things. Let not a single day go by without bringing something new to the field of science.",
136: "If everyone were concerned with what they themselves know, and not with what others know, they would certainly know themselves better. Many are too concerned with others and never stop comparing themselves; given that everyone does what they can and what they know, peering into someone else's garden does not lead to progress, but only to minding someone else's business, which is a big problem here.",
138: "We all make mistakes, and it's all about perception: do we treat it as an opportunity for positive change, or do we wait for others to change (as if we were perfect)?",
139: "Both sides are hurt to some extent, but everything starts from a chance, and this is where the &quot;magic&quot; of change begins.",
140: "See also &quot;Catch Me If You Can&quot;, inspired by real events. Frank Abagnale defrauds the system, not out of a culture of &quot;evil&quot; or defiance, but against a background of emotional insecurity that appeared in adolescence. The FBI agent who pursued him gave him chance after chance (3 in total), convinced that everything starts from a chance, a chance that must provide the emotional security the individual needs in order to bring about change.",
142: "It's all fine psychology, putting yourself in the other person's place, in other words giving up the &quot;ego&quot;, and giving a chance! It's like someone said: &quot;The secret of immortality is, first of all, to live a life worth remembering.&quot;",
})
EOF
python a0.py && cd ../corr && python show.py batch_013 1

# 2026-11-21T02:11:42 | 
ls "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13"

# 2026-11-21T02:12:08 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a0.py && cd ../corr && python show.py batch_013 1 && python show.py batch_013 2

# 2026-11-21T06:52:34 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a1.py && python a2.py && cd ../corr && python show.py batch_013 3 && python show.py batch_013 4

# 2026-11-21T06:53:09 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a3.py && python a4.py && cd ../corr && python show.py batch_013 5 && python show.py batch_013 6

# 2026-11-21T06:53:43 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a5.py && python a6.py && cd ../corr && python show.py batch_013 7 && python show.py batch_013 8

# 2026-11-21T06:54:20 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a7.py && python a8.py && cd ../corr && python show.py batch_013 9 > ../b13/s9.txt; python show.py batch_013 10 > ../b13/s10.txt; wc -c ../b13/s9.txt ../b13/s10.txt

# 2026-11-21T06:55:09 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a9.py && cd ../corr && python show.py batch_013 11 > ../b13/s11.txt; python show.py batch_013 12 > ../b13/s12.txt; echo done

# 2026-11-21T06:55:44 | 
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b13" && python a11.py && ls ../corr/corrections/batch_013 && cd ../corr && python apply.py batch_013
