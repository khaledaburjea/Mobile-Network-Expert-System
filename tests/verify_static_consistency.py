"""Independent, non-Prolog structural/reference check (not proof SWI-Prolog executes)."""
from pathlib import Path
import re,json
root=Path(__file__).resolve().parents[1]
source=(root/'src/mobile_network_expert.pl').read_text(encoding='utf-8')
html=(root/'tools/offline_diagnostic_tester.html').read_text(encoding='utf-8')
rules={}
for m in re.finditer(r"^diag_rule\((\d+),'([^']+)',\[([^\]]*)\],'([^']*)'\)\.",source,re.M):
    number=int(m.group(1));rules[number]={'id':number,'label':m.group(2),'facts':[x.strip() for x in m.group(3).split(',')],'advice':m.group(4)}
assert len(rules)==32,f'Expected 32 rules, found {len(rules)}'
cases={}
for m in re.finditer(r"m3_case\((\d+),'[^']+',\s*\[([^\]]*)\],(\d+)\)\.",source,re.S):
    cases[int(m.group(1))]=([x.strip() for x in m.group(2).split(',')],int(m.group(3)))
assert len(cases)==5,f'Expected five selected cases, found {len(cases)}'
examples={int(n):[x.strip() for x in facts.split(',')] for n,facts in re.findall(r'^example\((\d+),\[([^\]]+)\]\)\.',source,re.M)}
assert len(examples)==32
categories={}
for m in re.finditer(r"^category\(([a-z_0-9]+),'([^']+)',\[([^\]]+)\]\)\.",source,re.M):
    categories[m.group(1)]={'label':m.group(2),'ids':[int(x) for x in m.group(3).split(',')]}
assert len(categories)==10,categories.keys()
assert 'network_5g' in categories
assert not re.search(r'category\(5g|category\(\'5g\'',source)
for id,d in rules.items():
    for fact in d['facts']:
        assert re.search(r'^question\('+re.escape(fact)+r',',source,re.M),f'Unknown question {fact} in R{id}'
    assert any(id in category['ids'] for category in categories.values()),f'Unreachable R{id}'
def guess(facts):
    matched=[r for r in rules.values() if all(f in facts for f in r['facts'])]
    matched.sort(key=lambda r: (-(2 if r['id']==14 else 0),-len(r['facts']),r['id']))
    return matched[0]['id'] if matched else 0
for num,(facts,expected) in cases.items():
    got=guess(facts);assert got==expected,(num,got,expected)
for num,facts in examples.items():
    got=guess(facts);assert got==num,(num,got)
# Verify the HTML dataset matches the Prolog definitions.
m=re.search(r'^const DB=(\{.*?\});$',html,re.M)
assert m,'Offline tester DB missing'
db=json.loads(m.group(1))
assert db['categories']==categories,'Offline category labels/IDs diverge from Prolog'
for item in db['rules']:
    assert item==rules[item['id']],f'HTML differs from Prolog at R{item["id"]}'
print('STATIC CHECK PASS: 32 rules, 10 categories, 32 examples, 5 reference cases, HTML/Prolog data parity.')
print('LIMIT: not an SWI-Prolog execution test and not an independently validated expert accuracy assessment.')
