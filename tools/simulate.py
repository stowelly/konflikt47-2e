"""Price a unit build straight from the generated XML, evaluating BattleScribe modifiers.
build = (catalogue, unit name, {entry name: count}); quality group entries count like options."""
import sys, xml.etree.ElementTree as ET
NS = '{http://www.battlescribe.net/schema/catalogueSchema}'

def cost_of(e):
    c = e.find(f'{NS}costs/{NS}cost')
    return float(c.get('value')) if c is not None else 0.0

def price(cat, unit, picks):
    root = ET.parse(cat).getroot()
    u = next(e for e in root.iter(f'{NS}selectionEntry') if e.get('type') == 'unit' and e.get('name') == unit)
    entries = {e.get('name'): e for e in u.iter(f'{NS}selectionEntry') if e is not u}
    missing = [k for k in picks if k not in entries]
    if missing:
        raise KeyError(f'{unit}: no entry {missing}; have {list(entries)}')
    chosen = {entries[k].get('id'): n for k, n in picks.items()}
    # default quality if none picked
    for g in u.iter(f'{NS}selectionEntryGroup'):
        if g.get('defaultSelectionEntryId') and not any(e.get('id') in chosen for e in g.iter(f'{NS}selectionEntry')):
            chosen[g.get('defaultSelectionEntryId')] = 1
    total = cost_of(u)
    for e in u.iter(f'{NS}selectionEntry'):
        n = chosen.get(e.get('id'), 0)
        if not n:
            continue
        mx = e.find(f"{NS}constraints/{NS}constraint[@type='max']")
        if mx is not None and n > float(mx.get('value')):
            raise ValueError(f'{e.get("name")}: {n} exceeds max {mx.get("value")}')
        c = cost_of(e)
        for m in e.iter(f'{NS}modifier'):
            conds = m.findall(f'{NS}conditions/{NS}condition')
            if any(chosen.get(cd.get('childId'), 0) < float(cd.get('value')) for cd in conds):
                continue
            reps = m.findall(f'{NS}repeats/{NS}repeat')
            times = sum(chosen.get(r.get('childId'), 0) // int(float(r.get('value'))) for r in reps) if reps else 1
            if m.get('type') == 'set':
                c = float(m.get('value'))
            elif m.get('type') == 'increment':
                c += float(m.get('value')) * times
        total += c * n
    return total

if __name__ == '__main__':
    D = 'data'
    tests = [
        ('United_States', 'Rifle Squad', {'Veteran': 1, 'Additional Soldiers (No Mixed Quality)': 4,
          'Replace Rifle with SMG': 2, 'Anti-tank Grenades (whole unit)': 1}, 78 + 4*13 + 2*4 + 2*10),
        ('United_States', 'Rifle Squad', {'Inexperienced': 1, 'Additional Soldiers (No Mixed Quality)': 2}, 42 + 2*7),
        ('United_States', 'US Heavy Infantry Squad', {'Additional Soldiers in Grade 1 Powered Armour (No Mixed Quality)': 1,
          'ATRDs (whole unit)': 1}, 90 + 30 + 5*4),
        ('United_States', 'Paragon Squad', {'Additional Paragons': 3, 'Replace SMG with Heavy Tesla Rifle': 2,
          'Fanatics (whole unit)': 1}, 84 + 3*28 + 2*6 + 2*6),
        ('Axis', 'Hauptmann Heinrich Gross', {'Additional Soldiers in Advanced Body Armour armed with Assault Rifles': 2,
          'Panzerfausts (whole unit)': 1}, 170 + 60 + 5*3),
        ('Axis', 'Pz.Kpfw. IV Ausf. X', {'Veteran': 1, 'Add a Pintle-mounted MMG': 1,
          'Replace Turret-mounted Schwerefeld Projektor with Heavy Anti-tank Gun and Co-axial MMG': 1}, 306 + 15 - 30),
        ('United_States', 'M8A3(T) Scout Car', {'Add Pintle-mounted HMG': 1, 'Gain the Recce special rule': 1}, 110 + 25 + 10),
        ('Soviet_Bloc', 'T-34/ZP Medium Tank', {'Inexperienced': 1}, 192),
        ('British_Commonwealth', 'Merlin Heavy Walker', {}, 438),
        ('Empire_of_Japan', 'Platoon Commander – Officer in Assault-Frame Heavy Armour',
         {'+1 Luck': 1, 'Additional Soldiers in Assault-Frame Grade 1 Heavy Powered Armour armed with SMGs and Combat Blades': 1},
         52 + 15 + 26),
        ('Empire_of_Japan', 'Ghost Attack Squad', {'Additional Ghost Attack Soldiers': 2,
          'If armed with a Type 10 Shiboru Rifle, the NCO may take a Combat Blade (+1 Pen at Close Quarters)': 1}, 150 + 60 + 2),
    ]
    bad = 0
    for fac, unit, picks, want in tests:
        try:
            got = price(f'{D}/{fac}.cat', unit, picks)
        except Exception as ex:
            got = f'ERROR {ex}'
        flag = 'OK ' if got == want else 'BAD'
        bad += flag == 'BAD'
        print(flag, fac, unit, got, 'expected', want)
    sys.exit(1 if bad else 0)
