# 2026-11-25T15:25:57 | List batch articles
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_079; ls corrections/batch_079 2>/dev/null

# 2026-11-25T15:25:59 | Show article 0
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python show.py batch_079 0

# 2026-11-25T15:26:19 | Create converter helper
mkdir -p "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b079tools" && cat > "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/b079tools/conv.py" <<'EOF'
import sys, json, re, os
src, dst = sys.argv[1], sys.argv[2]
d = {}
for line in open(src, encoding='utf-8'):
    line = line.rstrip('\n')
    if not line.strip(): continue
    m = re.match(r'(E\d+) (<p .*</p>)$', line)
    assert m, line[:80]
    d[m.group(1)] = m.group(2)
if os.path.exists(dst): print("EXISTS, skip", dst); sys.exit()
json.dump(d, open(dst, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
print(dst, len(d))
EOF
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && mkdir -p corrections/batch_079 && ls corrections/batch_079

# 2026-11-25T15:26:39 | Convert article 0, show article 1
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ../b079tools/conv.py ../b079tools/a0.txt corrections/batch_079/the-first-threshold-of-leadership.html.json && python show.py batch_079 1

# 2026-11-25T15:27:01 | Convert article 1, show article 2
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ../b079tools/conv.py ../b079tools/a1.txt corrections/batch_079/the-flame-of-a-candle-held-by-an-invisible-hand.html.json && python show.py batch_079 2

# 2026-11-25T15:27:22 | Convert article 2, show article 3
cd "/c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/af976ad3-0c56-414d-a9e1-130b568ce10c/scratchpad/corr" && python ../b079tools/conv.py ../b079tools/a2.txt corrections/batch_079/the-flaming-tripod-from-which-the-priestess-utters-her-oracles.html.json && python show.py batch_079 3
