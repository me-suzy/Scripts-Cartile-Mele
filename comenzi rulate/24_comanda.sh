export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; sed 's/range(2)/range(1)/' tune3.py > fin.py
time (for k in b20 b10 b11 b13; do python fin.py $k > $k.log 2>&1 & done; wait); grep iter b??.log
for k in b20 b10 b11 b13; do python sheet.py ${k}_n.pdf "range(0,15)" ${k}_s.png 5 62 & done; wait
