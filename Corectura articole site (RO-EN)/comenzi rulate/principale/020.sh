# 2026-11-21T06:56:06 | Check publisher note wording in RO vs EN
cd "/e/Carte/BB/17 - Site Leadership/Principal" && grep -o "Not[aă].\{0,160\}" ro/$(python -c "
import json;b=json.load(open(r'C:\Users\necul\AppData\Local\Temp\claude\571f1e1e614cb40e\af976ad3-0c56-414d-a9e1-130b568ce10c\scratchpad\corr\batches\batch_013.json',encoding='utf-8'))
print([x['ro'] for x in b if x['en']=='are-you-a-skillful-manager.html'][0])") | tail -1; grep -o "Note.\{0,160\}" en/are-you-a-skillful-manager.html | tail -1
