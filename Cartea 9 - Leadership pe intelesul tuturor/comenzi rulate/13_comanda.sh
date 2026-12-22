export PYTHONIOENCODING=utf8; S="$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cd "$S/b9"; cp ../sheet.py .; python - <<'E'
exec(open('sheet.py').read().split('if __name__')[0]) if 'if __name__' in open('sheet.py').read() else exec(open('sheet.py').read())
sheet('orig.pdf',list(range(1,17)),'s1.png',8,40)
sheet('orig.pdf',[17,18,19,20,26,27,28,29,30,31,32,33,63,64,99,100],'s2.png',8,40)
E
ls s*.png; head -30 sheet.py
