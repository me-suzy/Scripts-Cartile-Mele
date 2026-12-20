Get-Content "C:\Users\necul\.claude\projects\E--Carte-BB-----carti-scrise-de-bebe\memory\*.md" -ErrorAction SilentlyContinue
$b='E:\Carte\BB\++++carti scrise de bebe'
foreach($d in 'GATA - CELE 63 de calitati ale liderului','20 - Atingerea maestrului','10 - Leadership - Magia Maiestriei - 13 Octombrie 2009 - Final','11 - Performanta in conducere - 4 Iunie 2009','13 - Leadership Puzzle - 8 iunie 2009'){ "== $d"; Get-ChildItem -LiteralPath "$b\$d" | % { "$($_.Length)`t$($_.LastWriteTime)`t$($_.Name)" } }
python --version; python -c "import docx,lxml,win32com.client,fitz;print('ok')"
Get-Process WINWORD -ErrorAction SilentlyContinue | select Id,MainWindowTitle
