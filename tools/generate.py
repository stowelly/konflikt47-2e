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
from weapons import EXTRA as EXTRA_WEAPONS, match, option_weapons  # noqa: E402
import platoons as PL  # noqa: E402
import errata  # noqa: E402

GST_NS = 'http://www.battlescribe.net/schema/gameSystemSchema'
CAT_NS = 'http://www.battlescribe.net/schema/catalogueSchema'
GAME_NAME = "Konflikt '47 (2nd Edition)"
REVISION = 1
SOURCE = 'Warlord Games army lists, December 2026'

FACTIONS = {
    'K47_Army-List_Axis_DEC_2026.txt': 'Axis',
    'K47_Army-List_British-Commonwealth_DEC_2026.txt': 'British Commonwealth',
    'K47_Army-List_Japan_DEC_2026.txt': 'Empire of Japan',
    'K47_Army-List_Soviet_DEC_2026.txt': 'Soviet Bloc',
    'K47_Army-List_USA_DEC_2026.txt': 'United States',
}

GENERIC_NOTE = "See the Konflikt '47 rulebook."
LIST_NOTE = 'See the {fac} army list (Warlord Games, December 2026).'
PUBLIC = False
WEAPONS = {}  # chart name -> profile, loaded from source/weapons.json
RULEBOOK = {}  # rule name -> {'text', 'page', 'weapon'}, loaded from source/rulebook.json
ARMY_RULES = {}  # faction -> {army rule name}
VEHICLE_SLOTS = ('Armoured Walker', 'Vehicle', 'Transport Vehicle or Tow')

# Unit rule names as printed in the army lists -> the rulebook's name for the rule.
RULE_ALIASES = {'Multi-Legged': 'Multi-legged', 'Two-legged': 'Two-Legged', 'Single-crew Walker': 'Single-Crew Walker',
                'Medic': 'Medic', 'Gun Shield': 'Gun Shield', 'Team': 'Team Weapon', 'Anti-tank Gun': 'Anti-Tank Gun',
                'Anti-Tank Launchers': 'Anti-tank Launchers'}


def canon_rule(name, vehicle=False):
    """(shared rule key, name to show) for a rule name from an army list or weapon chart.
    'Deadly (3)' -> ('Deadly (X)', 'Deadly (3)'); 'Flak (Light Automatic Cannon)' -> ('Flak', ...)."""
    shown = rule_key(name)
    base = re.sub(r'\s*\(.*$', '', shown).strip()
    m = re.match(r'^(Deadly|Tesla Arc|Corrosive)\s*(?:\(|D?\d)', shown)
    if m:
        return {'Deadly': 'Deadly (X)', 'Tesla Arc': 'Tesla Arc (X)', 'Corrosive': 'Corrosive (DX)'}[m.group(1)], shown
    if re.match(r'^HE\s*\(', shown):
        return 'HE', shown
    base = RULE_ALIASES.get(base, base)
    if base == 'Fast' and vehicle:
        return 'Fast (Vehicle)', shown
    for k in RULEBOOK:
        if k.lower() == base.lower():
            return k, shown
    return shown, shown


def weapon_rule_links(special):
    """Shared rule keys for a weapon's Special Rules column, e.g. 'Team, Fixed, HE (1")'."""
    out = []
    for part in re.split(r'[,;]', special or ''):
        part = part.strip().rstrip('*').strip()
        if not part or part in ('–', '-'):
            continue
        key, shown = canon_rule(part)
        if key in RULEBOOK and key not in [k for k, _ in out]:
            out.append((key, shown))
    return out


def rule_text(key):
    r = RULEBOOK.get(key)
    if not r:
        return GENERIC_NOTE
    if PUBLIC:
        return f"See the Konflikt '47 rulebook, page {r['page']}."
    return r['text']


def weapon_id(name):
    return gid('weapon', name)


def weapons_rules(names, skip=()):
    """Weapon special rules (key, shown) for the given chart weapons, once each, leaving out keys in skip."""
    out = []
    for n in names:
        for key, shown in weapon_rule_links(WEAPONS[n].get('Special Rules', '')):
            if key not in skip and key not in [k for k, _ in out]:
                out.append((key, re.sub(r'\s*\(.*$', '', shown) if key in ('HE', 'Tesla Arc (X)', 'Corrosive (DX)')
                            else shown))
    return out


def link_weapons(w, owner, names, generic_rules):
    names = [n for n in names if n in WEAPONS]
    if names:
        w.open('infoLinks')
        for n in names:
            w.leaf('infoLink', id=gid(owner, 'wlink', n), name=n, hidden='false', targetId=weapon_id(n), type='profile')
        for key, shown in weapons_rules(names):
            generic_rules.add(key)
            w.leaf('infoLink', id=gid(owner, 'wrule', key), name=shown, hidden='false', targetId=gid('grule', key),
                   type='rule')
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
                 'PIAT': 'PIAT', 'QLT': 'QLT', 'US': 'US', 'US6': 'US6', 'GAZ': 'GAZ', 'IV': 'IV', 'SSF': 'SSF'}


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


ALL_CATS = PL.SLOTS + PL.COUNTS


def cat_id(name):
    return gid('slot', name)


def model_count(comp):
    # Count leading quantities ("1 NCO and 5 Soldiers"), not designations like "Grade 1" or "Mk 2".
    nums = [int(n) for n in re.findall(r'(?<!Grade )(?<!Mk )(?<!Type )\b(\d+)(?:x)?\b', comp or '')]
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


ASSAULT_FORCE = gid('force', 'Assault Platoon')


def write_force(w, p, company=False):
    fid = gid('force', p['name'])
    w.open('forceEntry', id=fid, name=p['name'], hidden='false')
    if not company and p['name'] != 'Assault Platoon':
        # only as many of each other Platoon type as there are Assault Platoons
        w.open('modifiers')
        w.open('modifier', type='increment', field=gid(fid, 'max-forces'), value='1')
        w.open('repeats')
        w.leaf('repeat', field='forces', scope='roster', value='1', percentValue='false', shared='true',
               includeChildSelections='false', includeChildForces='true', childId=ASSAULT_FORCE, repeats='1',
               roundUp='false')
        w.close('repeats')
        w.close('modifier')
        w.close('modifiers')
    w.open('constraints')
    if company:
        w.leaf('constraint', field='forces', scope='roster', value='1', percentValue='false', shared='true',
               includeChildSelections='false', includeChildForces='true', id=gid(fid, 'max-forces'), type='max')
    elif p['name'] != 'Assault Platoon':
        w.leaf('constraint', field='forces', scope='roster', value='0', percentValue='false', shared='true',
               includeChildSelections='false', includeChildForces='true', id=gid(fid, 'max-forces'), type='max')
    w.close('constraints')
    w.open('rules')
    w.open('rule', id=gid(fid, 'rule'), name=p['name'], publicationId=gid('pub', 'rules'), page=str(p['page']),
           hidden='false')
    w.leaf('description', p['summary'])
    w.close('rule')
    if p['name'] == 'Assault Platoon':
        for title_, text in PL.FORCE_NOTES:
            w.open('rule', id=gid(fid, 'note', title_), name=title_, publicationId=gid('pub', 'rules'),
                   page='166', hidden='false')
            w.leaf('description', text)
            w.close('rule')
    w.close('rules')
    cats = dict(p['cats'])
    if company:
        cats.setdefault('Company Commander', (0, None))
        cats.setdefault(PL.HERO_CC, (0, None))
    else:
        cats.setdefault('Hero', (0, None))
        cats.setdefault(PL.HERO_CC, (0, None))
        cats.setdefault(PL.ANY_HERO, (0, 1))
        if p.get('transport'):
            cats.setdefault('Transport Vehicle or Tow', (0, 'per:' + p['transport']))
            cats.setdefault(p['transport'], (0, None))
    w.open('categoryLinks')
    for cat, (mn, mx) in cats.items():
        lid = gid(fid, 'link', cat)
        w.open('categoryLink', id=lid, name=cat, hidden='false', targetId=cat_id(cat), primary='false')
        per = isinstance(mx, str) and mx.startswith('per:')
        if per:
            w.open('modifiers')
            w.open('modifier', type='increment', field=gid(lid, 'max'), value='1')
            w.open('repeats')
            w.leaf('repeat', field='selections', scope='force', value='1', percentValue='false', shared='true',
                   includeChildSelections='true', includeChildForces='false', childId=cat_id(mx[4:]), repeats='1',
                   roundUp='false')
            w.close('repeats')
            w.close('modifier')
            w.close('modifiers')
        if mn or mx is not None:
            w.open('constraints')
            if mn:
                w.leaf('constraint', field='selections', scope='parent', value=mn, percentValue='false',
                       shared='true', includeChildSelections='true', includeChildForces='false',
                       id=gid(lid, 'min'), type='min')
            if mx is not None:
                w.leaf('constraint', field='selections', scope='parent', value=0 if per else mx,
                       percentValue='false', shared='true', includeChildSelections='true',
                       includeChildForces='false', id=gid(lid, 'max'), type='max')
            w.close('constraints')
        w.close('categoryLink')
    w.close('categoryLinks')
    w.close('forceEntry')


def gen_gst(generic_rules):
    w = W()
    w.open('gameSystem', id=GAME_ID, name=GAME_NAME, revision=REVISION, battleScribeVersion='2.03',
           authorName='Community', xmlns=GST_NS)
    w.leaf('readme', f"Generated from {SOURCE} and the Konflikt '47 rulebook (2025). Each Platoon is a force: "
                     'add an Assault Platoon first, then any other Platoons and a Company Command.')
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
    for cat in ALL_CATS:
        w.leaf('categoryEntry', id=cat_id(cat), name=cat, hidden='false')
    w.close('categoryEntries')
    w.open('forceEntries')
    for p in PL.PLATOONS:  # Assault Platoon first: New Recruit starts a list with the first force
        write_force(w, p)
    write_force(w, PL.COMPANY_HQ, company=True)
    w.close('forceEntries')
    w.open('sharedRules')
    for r in sorted(generic_rules | {k for k in RULEBOOK}):
        w.open('rule', id=gid('grule', r), name=r, publicationId=gid('pub', 'rules'),
               page=str(RULEBOOK[r]['page']) if r in RULEBOOK else None, hidden='false')
        w.leaf('description', rule_text(r))
        w.close('rule')
    w.close('sharedRules')
    if WEAPONS:
        w.open('sharedProfiles')
        for n, wp in WEAPONS.items():
            w.open('profile', id=weapon_id(n), name=n, hidden='false', typeId=PT_WEAPON, typeName='Weapon')
            w.open('characteristics')
            for c in WEAPON_CHARS:
                w.leaf('characteristic', wp.get(c, ''), name=c, typeId=chars_id(PT_WEAPON, c))
            w.close('characteristics')
            w.close('profile')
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
    slot, counts = PL.slot_for(utype)
    if slot is None:
        print(f'WARNING {fac} {name}: no platoon slot for unit type {utype!r}', file=sys.stderr)
        slot = 'Vehicle' if 'Vehicle' in utype or 'Tank' in utype else 'Specialist Infantry Squad'
    vehicle = slot in VEHICLE_SLOTS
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
    rules = []
    for r in u.get('special_rules', []):
        m = re.match(r'^(.+?) \((.{25,})\)$', r['name'])
        if not r['text'] and m and canon_rule(m.group(1), vehicle)[0] not in RULEBOOK \
                and m.group(1) not in ARMY_RULES.get(fac, {}):
            # 'Light Schienenkanone (A Schienenkanone mounted on a Panther may not be Overloaded)'
            r = {'name': m.group(1), 'text': m.group(2).rstrip('.') + '.'}
        rules.append(r)
    inline = [r for r in rules if r['text']]
    generic = [r for r in rules if not r['text']]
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
            base = re.sub(r'\s*\(.*$', '', r['name']).strip()
            army = next((a for a in ARMY_RULES.get(fac, {}) if a.lower() == base.lower()), None)
            if army:
                # an army special rule, e.g. the British 'Computational Systems'
                w.leaf('infoLink', id=gid(uid, 'info', r['name']), name=r['name'], hidden='false',
                       targetId=gid(fac, 'army-rule', army), type='rule')
                continue
            k, shown = canon_rule(r['name'], vehicle)
            if k not in RULEBOOK:
                print(f'WARNING {fac} {name}: rule {shown!r} is not in the rulebook', file=sys.stderr)
            generic_rules.add(k)
            w.leaf('infoLink', id=gid(uid, 'info', shown), name=shown, hidden='false', targetId=gid('grule', k),
                   type='rule')
        for n in std_weapons:
            w.leaf('infoLink', id=gid(uid, 'wlink', n), name=n, hidden='false', targetId=weapon_id(n), type='profile')
        unit_keys = {canon_rule(r['name'], vehicle)[0] for r in generic}
        for key, shown in weapons_rules(std_weapons, skip=unit_keys):
            generic_rules.add(key)
            w.leaf('infoLink', id=gid(uid, 'wrule', key), name=shown, hidden='false', targetId=gid('grule', key),
                   type='rule')
        w.close('infoLinks')
    w.open('categoryLinks')
    w.leaf('categoryLink', id=gid(uid, 'cat'), name=slot, hidden='false', targetId=cat_id(slot), primary='true')
    for c in counts:
        w.leaf('categoryLink', id=gid(uid, 'cat', c), name=c, hidden='false', targetId=cat_id(c), primary='false')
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
    if not vehicle:
        # the models the unit comes with, so New Recruit counts base + additional models
        n = model_count(F.get('Composition'))
        bid = gid(uid, 'base-models')
        w.open('selectionEntry', id=bid, name=F.get('Composition') or name, hidden='false', collective='false',
               import_='true', type='model')
        w.open('constraints')
        for kind in ('min', 'max'):
            w.leaf('constraint', field='selections', scope='parent', value=n, percentValue='false', shared='true',
                   includeChildSelections='false', includeChildForces='false', id=gid(bid, kind), type=kind)
        w.close('constraints')
        write_costs(w, 0)
        w.close('selectionEntry')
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
        cif = o.get('cost_if_upgrade')
        up_ids = [gid(uid, 'up', x['text']) for x in u.get('upgrades', [])
                  if cif and x['text'].lower().startswith(cif['upgrade'].lower())]
        if up_ids:  # e.g. SMGs cost +3 rather than +4 when the squad takes Tough Fighters
            w.open('modifiers')
            w.open('modifier', type='set', field=COST, value=cif['cost'])
            w.open('conditions')
            w.leaf('condition', field='selections', scope=uid, value='1', percentValue='false',
                   shared='true', includeChildSelections='true', includeChildForces='false',
                   childId=up_ids[0], type='atLeast')
            w.close('conditions')
            w.close('modifier')
            w.close('modifiers')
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
        link_weapons(w, oid, option_weapons(o['text']), generic_rules)
        write_costs(w, cost)
        w.close('selectionEntry')
        stats['options'] += 1
    for hs, c in (u.get('hero_stat_costs') or {}).items():
        oid = gid(uid, 'herostat', hs)
        w.open('selectionEntry', id=oid, name=f'+1 {hs}', hidden='false', collective='false', import_='true',
               type='upgrade')
        write_costs(w, c or 0)
        w.close('selectionEntry')
    rule_names = {canon_rule(r['name'], vehicle)[0] for r in u.get('special_rules', [])}
    if slot in ('Armoured Walker', 'Vehicle') and 'Command Vehicle' not in rule_names:
        # Armoured and Armoured Walker Platoons, rulebook page 170
        oid = gid(uid, 'platoon-command-vehicle')
        generic_rules.add('Command Vehicle')
        w.open('selectionEntry', id=oid, name='Platoon Command Vehicle (gains the Command Vehicle special rule)',
               hidden='false', collective='false', import_='true', type='upgrade')
        w.open('constraints')
        w.leaf('constraint', field='selections', scope='parent', value='1', percentValue='false', shared='true',
               includeChildSelections='false', includeChildForces='false', id=gid(oid, 'max'), type='max')
        w.close('constraints')
        w.open('infoLinks')
        w.leaf('infoLink', id=gid(oid, 'rule'), name='Command Vehicle', hidden='false',
               targetId=gid('grule', 'Command Vehicle'), type='rule')
        w.close('infoLinks')
        write_costs(w, 10)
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
        link_weapons(w, oid, match(up['text']), generic_rules)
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
                link_weapons(w, oid, option_weapons(o['text']), generic_rules)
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
    ARMY_RULES[fac] = {r['name'] for r in data['army_rules']}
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
    if WEAPONS:
        WEAPONS.update({n: dict(name=n, **p) for n, p in EXTRA_WEAPONS.items()})
    rpath = os.path.join(os.path.dirname(src), 'rulebook.json')
    if os.path.exists(rpath):
        RULEBOOK.update(errata.apply(json.load(open(rpath, encoding='utf-8'))))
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
