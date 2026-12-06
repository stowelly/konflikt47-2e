import json, sys
d=json.load(open(sys.argv[1]))
for f,x in d.items():
    print('==',f,len(x['units']),'units; army rules:',[r['name'] for r in x['army_rules']])
    for u in x['units']:
        p=[]
        F=u['fields']
        if not u['name']: p.append('NO NAME')
        if not u['points']: p.append('NO POINTS')
        if 'flat' in u['points'] and len(u['points'])>1: p.append(f"flat+quality {u['points']}")
        q=F.get('Quality',[])
        if not q: p.append('no quality')
        if len(F.get('Damage Value',[])) not in (1,len(q)): p.append(f"DV {F.get('Damage Value')} vs Q {q}")
        if len(F.get('Morale Value',[])) != len(q): p.append(f"MV {F.get('Morale Value')} vs Q {q}")
        if 'flat' not in u['points'] and set(u['points'])!=set(q): p.append(f"pts {u['points']} vs Q {q}")
        for k in ('Unit Type','Standard Weapons','Movement'):
            if not F.get(k): p.append('missing '+k)
        for o in u.get('options',[])+u.get('upgrades',[]):
            if not o['text'] or ('cost' not in o and 'cost_by_quality' not in o): p.append(f"bad opt {o}")
        for r in u['special_rules']:
            if len(r['name'])>50 or r['name'][:1].islower(): p.append(f"odd rule {r['name'][:60]}")
        if p: print(f"  {u['name']} (L{u['source_line']}): "+' | '.join(p))
