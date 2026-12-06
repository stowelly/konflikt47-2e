"""Generate BattleScribe data (one .gst plus one .cat per faction) from source/units.json.

Usage: python3 tools/generate.py source/units.json OUT_DIR
"""
import hashlib
import json
import os
import re
import sys
from xml.sax.saxutils import escape, quoteattr

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from weapons import match, option_weapons  # noqa: E402

GST_NS = 'http://www.battlescribe.net/schema/gameSystemSchema'
CAT_NS = 'http://www.battlescribe.net/schema/catalogueSchema'
GAME_NAME = "Konflikt '47 (2nd Edition)"
REVISION = 1
SOURCE = 'Warlord Games army lists, November 2026'

FACTIONS = {
    'K47_Army-List_Axis_NOV_2026.txt': 'Axis',
    'K47_Army-List_British-Commonwealth_NOV_2026-1.txt': 'British Commonwealth',
    'K47_Army-List_Japan_NOV_2026.txt': 'Empire of Japan',
    'K47_Army-List_Soviet_NOV_2026-1.txt': 'Soviet Bloc',
    'K47_Army-List_US_NOV_2026.txt': 'United States',
}

CATEGORIES = [
    ('Heroes', ('Hero',)),
    ('Headquarters', ('Company Commander', 'Platoon Commander', 'Commissar', 'Inspirational Officer',
                      'Medic', 'Forward Observer')),
    ('Infantry', ('Basic Infantry', 'Advanced Infantry', 'Specialist Infantry', 'Heroic Specialist Infantry')),
    ('Infantry Teams', ('Machine Gun Team', 'Anti-tank Team', 'Sniper Team', 'Light Mortar Team', 'Mortar Team',
                        'Flamethrower Team', 'Team Leader')),
    ('Artillery and Anti-tank Guns', ('Anti-tank Gun', 'Field Artillery')),
    ('Walkers', ('Scout Walker', 'Light Walker', 'Medium Walker', 'Heavy Walker', 'Super-heavy Walker')),
    ('Tanks', ('Light Tank', 'Medium Tank', 'Heavy Tank', 'Super-heavy Tank')),
    ('Emplacements', ('Medium Emplacement',)),
    ('Armoured Cars and Anti-aircraft Vehicles', ('Armoured Car', 'Anti-aircraft Vehicle')),
    ('Transports and Tows', ('Transport Vehicle',)),
]

GENERIC_NOTE = "See the Konflikt '47 rulebook."
LIST_NOTE = 'See the {fac} army list (Warlord Games, November 2026).'
PUBLIC = False
WEAPONS = {}  # chart name -> profile, loaded from source/weapons.json


def weapon_id(name):
    return gid('weapon', name)


def link_weapons(w, owner, names):
    names = [n for n in names if n in WEAPONS]
    if names:
        w.open('infoLinks')
        for n in names:
            w.leaf('infoLink', id=gid(owner, 'wlink', n), name=n, hidden='false', targetId=weapon_id(n), type='profile')
        w.close('infoLinks')


def gid(*parts):
    h = hashlib.md5('|'.join(parts).encode()).hexdigest()
    return f'{h[0:4]}-{h[4:8]}-{h[8:12]}-{h[12:16]}'


def attr(v):
    return quoteattr(str(v))


ROMAN = {'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', 'IIC'}
SPECIAL_WORDS = {'PZ.KPFW.': 'Pz.Kpfw.', 'PZ.KPFL.': 'Pz.Kpfl.', 'SD.KFZ.': 'Sd.Kfz.', 'AUSF.': 'Ausf.',
                 'MK': 'Mk', 'PANZER.': 'Panzer', 'MIT': 'mit', 'OF': 'of', 'THE': 'the', 'AND': 'and',
                 'IN': 'in', 'VON': 'von', 'DER': 'der', 'B': 'B', 'FOR': 'for', 'HMG': 'HMG', 'MMG': 'MMG',
                 'PIAT': 'PIAT', 'QLT': 'QLT', 'US': 'US', 'US6': 'US6', 'GAZ': 'GAZ', 'IV': 'IV'}


def title(name):
    words = []
    for i, w in enumerate(name.split()):
        core = w.strip("‘’'\"(),")
        if core in SPECIAL_WORDS and (i > 0 or SPECIAL_WORDS[core][0].isupper()):
            words.append(w.replace(core, SPECIAL_WORDS[core]))
        elif core in ROMAN or re.search(r'\d', core) or (('-' in core or '/' in core)
                                                          and all(len(p) <= 2 for p in re.split('[-/]', core))):
            words.append(w)
        else:
            words.append('-'.join(p[:1] + p[1:].lower() if p[:1].isalpha() else p[:2] + p[2:].lower()
                                  for p in w.split('-')))
    s = ' '.join(words)
    # The PDF font drops macrons (ONRYŌ prints as 'ONRYO-'); Japanese romaji is not an acronym.
    for old, new in (('Onryo-', 'Onryō'), ('KE-HO', 'Ke-Ho'), ('-KAI', '-Kai')):
        s = s.replace(old, new)
    return s[0].upper() + s[1:]


def category_for(unit_type):
    for cat, keys in CATEGORIES:
        if any(unit_type.startswith(k) for k in keys):
            return cat
    return 'Infantry Teams'


def model_count(comp):
    # Count leading quantities ("1 NCO and 5 Soldiers"), not designations like "Grade 1" or "Mk 2".
    nums = [int(n) for n in re.findall(r'(?<!Grade )(?<!Mk )(?<!Type )\b(\d+)\b', comp or '')]
    return sum(nums) if nums else 1


def limit_max(limit):
    if not limit:
        return None
    m = re.match(r'(\d+)', limit)
    if m:
        return int(m.group(1))
    words = {'one': 1, 'two': 2, 'three': 3}
    w = limit.split()[0].lower()
    return words.get(w)


class W:
    """Tiny XML writer."""

    def __init__(self):
        self.out = ['<?xml version="1.0" encoding="UTF-8" standalone="yes"?>']
        self.depth = 0

    def open(self, tag, **a):
        self.out.append('  ' * self.depth + f'<{tag}{self._a(a)}>')
        self.depth += 1

    def close(self, tag):
        self.depth -= 1
        self.out.append('  ' * self.depth + f'</{tag}>')

    def leaf(self, tag, text=None, **a):
        if text is None:
            self.out.append('  ' * self.depth + f'<{tag}{self._a(a)}/>')
        else:
            self.out.append('  ' * self.depth + f'<{tag}{self._a(a)}>{escape(str(text))}</{tag}>')

    @staticmethod
    def _a(a):
        return ''.join(f' {k.rstrip("_").replace("__", ":")}={attr(v)}' for k, v in a.items() if v is not None)

    def text(self):
        return '\n'.join(self.out) + '\n'


# Profile and cost type ids are fixed so catalogues can reference them.
COST = gid('cost', 'pts')
PT_UNIT = gid('pt', 'unit')
PT_HERO = gid('pt', 'hero')
PT_RIFT = gid('pt', 'rift')
PT_WEAPON = gid('pt', 'weapon')
UNIT_CHARS = ['Unit Type', 'Composition', 'Base Size', 'Standard Weapons', 'Movement', 'Damage Value',
              'Morale Value', 'Transport', 'Tow']
HERO_CHARS = ['Guts', 'Rift Mastery', 'Luck']
RIFT_CHARS = ['Condition', 'Rift Dice', 'Active Rift Enhancement', 'Surging Bonus', 'Exhausted Penalty', 'Notes']
WEAPON_CHARS = ['Range', 'Shots', 'Pen', 'Special Rules']
GAME_ID = gid('game', 'k47-2e')


def chars_id(pt, name):
    return gid('char', pt, name)


def write_costs(w, value):
    w.open('costs')
    w.leaf('cost', name='pts', typeId=COST, value=value)
    w.close('costs')


def write_profile(w, pid, name, ptype, ptype_name, chars, values):
    w.open('profile', id=pid, name=name, hidden='false', typeId=ptype, typeName=ptype_name)
    w.open('characteristics')
    for c in chars:
        w.leaf('characteristic', values.get(c, ''), name=c, typeId=chars_id(ptype, c))
    w.close('characteristics')
    w.close('profile')


def gen_gst(generic_rules):
    w = W()
    w.open('gameSystem', id=GAME_ID, name=GAME_NAME, revision=REVISION, battleScribeVersion='2.03',
           authorName='Community', xmlns=GST_NS)
    w.leaf('readme', f'Generated from {SOURCE}. Weapon statistics and Platoon (Force Selection) rules are in '
                     "the Konflikt '47 rulebook and are not included.")
    w.open('publications')
    w.leaf('publication', id=gid('pub', 'lists'), name=SOURCE)
    w.leaf('publication', id=gid('pub', 'rules'), name="Konflikt '47 Rulebook (2025)")
    w.close('publications')
    w.open('costTypes')
    w.leaf('costType', id=COST, name='pts', defaultCostLimit='-1', hidden='false')
    w.close('costTypes')
    w.open('profileTypes')
    for pt, name, chars in ((PT_UNIT, 'Unit', UNIT_CHARS), (PT_HERO, 'Hero Statistics', HERO_CHARS),
                            (PT_RIFT, 'Rift Unit', RIFT_CHARS), (PT_WEAPON, 'Weapon', WEAPON_CHARS)):
        w.open('profileType', id=pt, name=name)
        w.open('characteristicTypes')
        for c in chars:
            w.leaf('characteristicType', id=chars_id(pt, c), name=c)
        w.close('characteristicTypes')
        w.close('profileType')
    w.close('profileTypes')
    w.open('categoryEntries')
    for cat, _ in CATEGORIES:
        w.leaf('categoryEntry', id=gid('cat', cat), name=cat, hidden='false')
    w.close('categoryEntries')
    w.open('forceEntries')
    w.open('forceEntry', id=gid('force', 'main'), name="Konflikt '47 Force", hidden='false')
    w.open('rules')
    w.open('rule', id=gid('rule', 'force-note'), name='Force Selection', hidden='false')
    w.leaf('description', 'Platoon structure is not enforced: build Platoons using the Force Selection rules '
                          "in the Konflikt '47 rulebook (pages 164-171).")
    w.close('rule')
    w.close('rules')
    w.open('categoryLinks')
    for cat, _ in CATEGORIES:
        w.leaf('categoryLink', id=gid('force-cat', cat), name=cat, hidden='false', targetId=gid('cat', cat),
               primary='false')
    w.close('categoryLinks')
    w.close('forceEntry')
    w.close('forceEntries')
    w.open('sharedRules')
    for r in sorted(generic_rules):
        w.open('rule', id=gid('grule', r), name=r, publicationId=gid('pub', 'rules'), hidden='false')
        w.leaf('description', GENERIC_NOTE)
        w.close('rule')
    w.close('sharedRules')
    if WEAPONS:
        w.open('sharedProfiles')
        for n, wp in WEAPONS.items():
            write_profile(w, weapon_id(n), n, PT_WEAPON, 'Weapon', WEAPON_CHARS,
                          {'Range': wp['Range'], 'Shots': wp['Shots'], 'Pen': wp['Pen'],
                           'Special Rules': wp['Special Rules']})
        w.close('sharedProfiles')
    w.close('gameSystem')
    return w.text()


def rule_key(name):
    return re.sub(r'\s+', ' ', name).strip()


def gen_unit(w, fac, u, generic_rules, stats):
    F = u['fields']
    name = title(u['name'])
    uid = gid(fac, 'unit', u['name'])
    utype = F.get('Unit Type', '')
    cat = category_for(utype)
    qualities = F.get('Quality', [])
    pts = u['points']
    flat = pts.get('flat') if 'flat' in pts else (pts[qualities[0]] if len(qualities) == 1 and qualities[0] in pts else None)
    w.open('selectionEntry', id=uid, name=name, page=None, hidden='false', collective='false', import_='true',
           type='unit', publicationId=gid('pub', 'lists'))
    # Profiles
    w.open('profiles')
    base = {k: F.get(k, '') for k in UNIT_CHARS}
    if len(qualities) <= 1:
        base['Damage Value'] = ' / '.join(F.get('Damage Value', []))
        base['Morale Value'] = ' / '.join(F.get('Morale Value', []))
        if qualities:
            base['Unit Type'] = f"{utype} ({qualities[0]})"
    else:
        dv, mv = F.get('Damage Value', []), F.get('Morale Value', [])
        base['Damage Value'] = ' / '.join(f'{q[:3]} {d}' for q, d in zip(qualities, dv)) if len(dv) == len(qualities) else ' / '.join(dv)
        base['Morale Value'] = ' / '.join(f'{q[:3]} {m}' for q, m in zip(qualities, mv))
    write_profile(w, gid(uid, 'profile'), name, PT_UNIT, 'Unit', UNIT_CHARS, base)
    if u.get('hero_stats'):
        write_profile(w, gid(uid, 'hero'), name, PT_HERO, 'Hero Statistics', HERO_CHARS,
                      {k: str(v) for k, v in u['hero_stats'].items()})
    if u.get('rift'):
        r = dict(u['rift'])
        r['Condition'] = r.pop('condition', None) or ''
        if PUBLIC:  # keep the dice count and the ability's name, drop the rules text
            for k in ('Active Rift Enhancement', 'Surging Bonus', 'Exhausted Penalty', 'Notes'):
                if r.get(k):
                    head = re.match(r'^([^.!]{1,40}[.!])', r[k])
                    r[k] = (head.group(1) + ' ' if head and k == 'Active Rift Enhancement' else '') + LIST_NOTE.format(fac=fac)
        write_profile(w, gid(uid, 'rift'), 'Rift Unit', PT_RIFT, 'Rift Unit', RIFT_CHARS, r)
    w.close('profiles')
    # Rules
    inline = [r for r in u.get('special_rules', []) if r['text']]
    generic = [r for r in u.get('special_rules', []) if not r['text']]
    if inline:
        w.open('rules')
        for r in inline:
            w.open('rule', id=gid(uid, 'rule', r['name']), name=r['name'], hidden='false')
            w.leaf('description', LIST_NOTE.format(fac=fac) if PUBLIC else r['text'])
            w.close('rule')
        w.close('rules')
    std_weapons = [n for n in match(F.get('Standard Weapons', '').replace(' / ', ' ')) if n in WEAPONS]
    stats['weapon_links'] += len(std_weapons)
    if generic or std_weapons:
        w.open('infoLinks')
        for r in generic:
            k = rule_key(r['name'])
            generic_rules.add(k)
            w.leaf('infoLink', id=gid(uid, 'info', k), name=k, hidden='false', targetId=gid('grule', k), type='rule')
        for n in std_weapons:
            w.leaf('infoLink', id=gid(uid, 'wlink', n), name=n, hidden='false', targetId=weapon_id(n), type='profile')
        w.close('infoLinks')
    w.open('categoryLinks')
    w.leaf('categoryLink', id=gid(uid, 'cat'), name=cat, hidden='false', targetId=gid('cat', cat), primary='true')
    w.close('categoryLinks')

    # Children
    entries, groups = [], []
    quality_ids = {}
    if flat is None:
        quality_ids = {q: gid(uid, 'quality', q) for q in qualities if q in pts}
    adds = []  # ids of "additional model" options, for per-model upgrade costs
    opts = u.get('options', [])
    simple, grouped = [], {}
    for o in opts:
        txt = o['text']
        key = o.get('exclusive_group')
        if not key and not o.get('per_model'):
            m = re.match(r'^Replace (.+?) with ', txt)
            if m:
                key = 'Replace ' + m.group(1)
        (grouped.setdefault(key, []) if key else simple).append(o)
    w.open('selectionEntries')
    for o in simple:
        oid = gid(uid, 'opt', o['text'])
        is_add = re.match(r'^(Additional|Accompanied|Add up to)', o['text']) and o.get('per_model')
        mx = limit_max(o.get('limit'))
        if mx is None:
            m = re.match(r'^Add up to (\d+)', o['text'])
            mx = int(m.group(1)) if m else (None if o.get('per_model') and o.get('limit') in ('Any', 'All') else 1)
        if is_add:
            adds.append(oid)
        cbq = o.get('cost_by_quality')
        cost = o.get('cost', cbq.get('Regular', next(iter(cbq.values()))) if cbq else 0)
        w.open('selectionEntry', id=oid, name=o['text'], hidden='false', collective='false', import_='true',
               type='model' if is_add else 'upgrade')
        if cbq and quality_ids:
            w.open('modifiers')
            for q, c in cbq.items():
                if q in quality_ids and c != cost:
                    w.open('modifier', type='set', field=COST, value=c)
                    w.open('conditions')
                    w.leaf('condition', field='selections', scope=uid, value='1', percentValue='false',
                           shared='true', includeChildSelections='true', includeChildForces='false',
                           childId=quality_ids[q], type='atLeast')
                    w.close('conditions')
                    w.close('modifier')
            w.close('modifiers')
        if mx is not None:
            w.open('constraints')
            w.leaf('constraint', field='selections', scope='parent', value=mx, percentValue='false', shared='true',
                   includeChildSelections='false', includeChildForces='false', id=gid(oid, 'max'), type='max')
            w.close('constraints')
        link_weapons(w, oid, option_weapons(o['text']))
        write_costs(w, cost)
        w.close('selectionEntry')
        stats['options'] += 1
    for hs, c in (u.get('hero_stat_costs') or {}).items():
        oid = gid(uid, 'herostat', hs)
        w.open('selectionEntry', id=oid, name=f'+1 {hs}', hidden='false', collective='false', import_='true',
               type='upgrade')
        write_costs(w, c or 0)
        w.close('selectionEntry')
    # Squad upgrades: per-model cost x models (base + each additional model taken)
    base_models = model_count(F.get('Composition'))
    for up in u.get('upgrades', []):
        oid = gid(uid, 'up', up['text'])
        per = up.get('cost', 0)
        w.open('selectionEntry', id=oid, name=f"{up['text']} (whole unit)", hidden='false', collective='false',
               import_='true', type='upgrade')
        if adds and per:
            w.open('modifiers')
            for a in adds:
                w.open('modifier', type='increment', field=COST, value=per)
                w.open('repeats')
                w.leaf('repeat', field='selections', scope=uid, value='1', percentValue='false', shared='true',
                       includeChildSelections='true', includeChildForces='false', childId=a, repeats='1',
                       roundUp='false')
                w.close('repeats')
                w.close('modifier')
            w.close('modifiers')
        w.open('constraints')
        w.leaf('constraint', field='selections', scope='parent', value='1', percentValue='false', shared='true',
               includeChildSelections='false', includeChildForces='false', id=gid(oid, 'max'), type='max')
        w.close('constraints')
        link_weapons(w, oid, match(up['text']))
        write_costs(w, per * base_models)
        w.close('selectionEntry')
        stats['upgrades'] += 1
    w.close('selectionEntries')
    if quality_ids or grouped:
        w.open('selectionEntryGroups')
        if quality_ids:
            default = quality_ids.get('Regular', next(iter(quality_ids.values())))
            w.open('selectionEntryGroup', id=gid(uid, 'qgroup'), name='Quality', hidden='false', collective='false',
                   import_='true', defaultSelectionEntryId=default)
            w.open('constraints')
            for t in ('min', 'max'):
                w.leaf('constraint', field='selections', scope='parent', value='1', percentValue='false',
                       shared='true', includeChildSelections='false', includeChildForces='false',
                       id=gid(uid, 'qgroup', t), type=t)
            w.close('constraints')
            w.open('selectionEntries')
            for q, qid in quality_ids.items():
                w.open('selectionEntry', id=qid, name=q, hidden='false', collective='false', import_='true',
                       type='upgrade')
                write_costs(w, pts[q])
                w.close('selectionEntry')
            w.close('selectionEntries')
            w.close('selectionEntryGroup')
        for key, os_ in grouped.items():
            g = gid(uid, 'grp', key)
            w.open('selectionEntryGroup', id=g, name=key, hidden='false', collective='false', import_='true')
            w.open('constraints')
            w.leaf('constraint', field='selections', scope='parent', value='1', percentValue='false', shared='true',
                   includeChildSelections='false', includeChildForces='false', id=gid(g, 'max'), type='max')
            w.close('constraints')
            w.open('selectionEntries')
            for o in os_:
                oid = gid(uid, 'opt', o['text'])
                w.open('selectionEntry', id=oid, name=o['text'], hidden='false', collective='false', import_='true',
                       type='upgrade')
                link_weapons(w, oid, option_weapons(o['text']))
                write_costs(w, o.get('cost', 0))
                w.close('selectionEntry')
                stats['options'] += 1
            w.close('selectionEntries')
            w.close('selectionEntryGroup')
        w.close('selectionEntryGroups')
    write_costs(w, flat if flat is not None else 0)
    w.close('selectionEntry')
    stats['units'] += 1


def gen_cat(fac, data, generic_rules, stats):
    w = W()
    w.open('catalogue', id=gid('cat-file', fac), name=fac, revision=REVISION, battleScribeVersion='2.03',
           library='false', gameSystemId=GAME_ID, gameSystemRevision=REVISION, authorName='Community',
           xmlns=CAT_NS)
    w.open('selectionEntries')
    for u in data['units']:
        gen_unit(w, fac, u, generic_rules, stats)
    w.close('selectionEntries')
    w.open('rules')
    for r in data['army_rules']:
        w.open('rule', id=gid(fac, 'army-rule', r['name']), name=r['name'], hidden='false')
        w.leaf('description', LIST_NOTE.format(fac=fac) if PUBLIC else r['text'])
        w.close('rule')
    w.close('rules')
    w.close('catalogue')
    return w.text().replace('import_=', 'import=')


def main(src, out):
    data = json.load(open(src, encoding='utf-8'))
    wpath = os.path.join(os.path.dirname(src), 'weapons.json')
    if os.path.exists(wpath):
        WEAPONS.update({x['name']: x for x in json.load(open(wpath, encoding='utf-8'))})
    generic = set()
    report = {}
    for f, fac in FACTIONS.items():
        stats = {'units': 0, 'options': 0, 'upgrades': 0, 'weapon_links': 0}
        xml = gen_cat(fac, data[f], generic, stats)
        open(f"{out}/{fac.replace(' ', '_')}.cat", 'w', encoding='utf-8').write(xml)
        report[fac] = stats
    open(f'{out}/Konflikt_47_2e.gst', 'w', encoding='utf-8').write(gen_gst(generic))
    print(json.dumps(report, indent=1))
    print(len(generic), 'shared rules')


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if a != '--public']
    PUBLIC = '--public' in sys.argv
    main(args[0], args[1])
