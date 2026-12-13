# Checks that every item id in presets.lua exists in Windower's item resources.
#   python tests/check_presets.py <path to Windower's res/items.lua>
# (res/items.lua in your Windower folder, or resources_data/items.lua from github.com/Windower/Resources)
import re
import sys

items = {}
for line in open(sys.argv[1], encoding='utf-8'):
    m = re.match(r'\s*\[(\d+)\] = \{id=\d+,en="((?:[^"\\]|\\.)*)"', line)
    if m:
        items[int(m.group(1))] = m.group(2)

src = open('presets.lua', encoding='utf-8').read()
bad, total = [], 0
for block in re.finditer(r'\{label = "([^"]+)", ids = \{([^}]*)\}', src):
    for i in re.findall(r'\d+', block.group(2)):
        total += 1
        if int(i) not in items:
            bad.append((block.group(1), i))
instances = re.findall(r'\{name = "([^"]+)"', src)
print('%d instances, %d item ids' % (len(instances), total))
print('ALL PASS' if not bad else 'MISSING: %s' % bad)
