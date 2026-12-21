"""Parse Warlord Games' Konflikt '47 army list PDFs (converted with `pdftotext -layout`)
into a structured JSON model: one entry per unit with points, profile and options.

Usage: python3 parse_lists.py OUT.json LIST1.txt [LIST2.txt ...]
"""
import json
import re
import sys

QUALITIES = ('Inexperienced', 'Regular', 'Veteran')
HERO_STATS = ('Guts', 'Luck', 'Rift Mastery')
FOOTER = re.compile(r'Permission to download|^\s*(January|February|March|April|May|June|July|August|'
                    r'September|October|November|December) \d{4}\s+\d+\s*$')
SEG = re.compile(r'\S(?:.*?\S)?(?=\s{3,}|\s*$)')
LABELS = ('Unit Composition', 'Team Composition', 'Unit Type', 'Base Size', 'Standard Weapons',
          'Standard Weapon', 'Transport', 'Tow')
SECTION = re.compile(r'^\s*(SPECIAL RULES|RIFT UNIT(?: \([^)]*\))?|HERO STATISTICS|OPTIONS?|'
                     r'(?:SQUAD|TEAM|VEHICLE) UPGRADES)\b')
NUM = re.compile(r'^([+\-–]?)\s*(\d+)$')
QNUM = re.compile(r'^(Inexperienced|Regular|Veteran):?\s+([+\-–]?\d+)$')
LIMIT = re.compile(r'^(\d+|One|Two|Three|Any|All)\b.*\bper\b|^(Max|Up to)\b', re.I)


def segments(line):
    return [(m.start(), m.group(0)) for m in SEG.finditer(line)]


def clean(lines):
    return [('' if FOOTER.search(l) else l.replace('\f', '').rstrip()) for l in lines]


def is_heading(s):
    s = s.strip()
    return (len(s) > 3 and s.upper() == s and re.search('[A-Z]{3}', s) and ':' not in s
            and not re.fullmatch(r'[\d\s]+', s) and not SECTION.match(s) and not s.startswith('•'))


def find_units(lines):
    """Return [(name_line_idx, req_line_idx, name)]."""
    found = []
    for i, l in enumerate(lines):
        if 'REQUISITION POINTS' not in l:
            continue
        left = l.split('REQUISITION POINTS')[0].strip()
        if left and ':' not in left:
            found.append((i, i, left))
            continue
        for j in range(i - 1, max(0, i - 60), -1):
            s = lines[j].strip()
            if is_heading(s):
                found.append((j, i, re.split(r'\s{3,}', s)[0]))
                break
        else:
            found.append((i, i, None))
    return found


def parse_points(seg_list):
    joined = ' '.join(s for _, s in seg_list)
    return {q: int(v) for q, v in re.findall(r'(Inexperienced|Regular|Veteran):?\s+(\d+)', joined)}


def group_bullets(lines):
    """Group the lines of a bulleted table into items. Wrapped items put the bullet on any
    line, so each bullet-less line joins the nearest bullet line (ties go to the earlier one)."""
    rows = [l for l in lines if l.strip()]
    bullets = [i for i, l in enumerate(rows) if '•' in l]
    if not bullets:
        return [rows] if rows else []
    items = {b: [] for b in bullets}
    owner = {}
    for b in bullets:
        after = rows[b].split('•', 1)[1]
        segs = segments(after)
        centred = not segs or segs[0][0] > 30 or all(NUM.match(x) or LIMIT.match(x) for _, x in segs)
        if centred and b - 1 >= 0 and b - 1 not in bullets:
            owner[b - 1] = b
    for i, l in enumerate(rows):
        nxt_b = min([b for b in bullets if b > i], default=None)
        if i in owner:
            items[owner[i]].append(l)
            continue
        # an unbulleted line that opens a new option ('Replace X with a Medium' above '• Radium Cannon')
        # belongs to the bullet right below it, not to the option above
        if i not in bullets and nxt_b == i + 1 and any(b < i for b in bullets) \
                and re.match(r'(Replace|Add|Remove|Gain|Upgrade)\s', l.replace('•', ' ').strip()):
            items[nxt_b].append(l)
            continue
        if i not in bullets and nxt_b is not None and (l.strip().startswith('Inexperienced') or (
                l.rstrip().endswith(',') and nxt_b == i + 1
                and rows[nxt_b].split('•', 1)[1].strip()[:1].islower())):
            items[nxt_b].append(l)
            continue
        prev = max([b for b in bullets if b <= i], default=None)
        items[prev if prev is not None else nxt_b].append(l)
    return [items[b] for b in bullets]


def parse_item(item_lines, limit_col=None):
    text, cost, qcost, limit, alt, choices, starred = [], None, {}, None, None, {}, False
    for l in item_lines:
        for c, s in segments(l.replace('•', ' ')):
            m, q = NUM.match(s), QNUM.match(s)
            if limit_col and c >= limit_col - 8 and (m or s.lower() in ('any', 'all', '-', '–')):
                limit = s
            elif re.match(r'^[+\-–]?\d+\s*/\s*[+\-–]?\d+\*$', s):
                cost = int(s.split('/')[0].strip().replace('–', '-'))  # '+4/+3*': the starred cost is footnoted
                starred = True
            elif re.match(r'^[+\-–]?\d+\s*/\s*[+\-–]?\d+$', s):
                alt = [int(x.strip().replace('–', '-')) for x in s.split('/')]
            elif re.match(r'^[+\-–]?\d+ each$', s):
                cost = int(s.split()[0].replace('–', '-'))
            elif q:
                qcost[q.group(1)] = int(q.group(2).replace('–', '-'))
            elif s in QUALITIES or s in HERO_STATS:
                text.append('@' + s)  # quality / hero-stat label whose number follows on the same line
            elif m:
                if text and text[-1].startswith('@'):
                    lab = text.pop()[1:]
                    (choices if lab in HERO_STATS else qcost)[lab] = int(m.group(1).replace('–', '-') + m.group(2))
                else:
                    cost = int((m.group(1).replace('–', '-')) + m.group(2))
            elif s.lower() == 'free':
                cost = 0
            elif LIMIT.match(s):
                limit = s
            else:
                text.append(s)
    text = ' '.join(t for t in text if not t.startswith('@'))
    text = re.sub(r'\s+', ' ', text).strip()
    out = {'text': text}
    if qcost:
        out['cost_by_quality'] = qcost
    if cost is not None:
        out['cost'] = cost
    if limit:
        out['limit'] = limit
    if alt:
        out['alternatives'] = alt
    if choices:
        out['choices'] = choices
    if starred:
        out['starred'] = True
    return out


def parse_rules(block):
    """Special-rule bullets → [{'name', 'text'}]."""
    rules = []
    for item in group_bullets(block):
        t = re.sub(r'\s+', ' ', ' '.join(l.replace('•', ' ').strip() for l in item)).strip()
        if not t:
            continue
        name, _, desc = t.partition(' – ')
        if len(name) > 80:
            name, desc = t, ''
        rules.append({'name': name.strip(), 'text': desc.strip()})
    return rules


def parse_unit(lines, name, req_idx, end_idx):
    body = lines[req_idx:end_idx]
    req_col = lines[req_idx].find('REQUISITION POINTS')
    u = {'name': name, 'fields': {}, 'points': {}}
    # Header area: fields on the left, points on the right.
    last_label = None
    i = 0
    while i < len(body):
        l = body[i]
        if SECTION.match(l):
            break
        segs = segments(l)
        right = [(c, s) for c, s in segs if c >= req_col - 12 and req_col > 0]
        left = [(c, s) for c, s in segs if not (c >= req_col - 12 and req_col > 0)]
        u['points'].update(parse_points(right))
        joined = ' '.join(s for _, s in right)
        for c, s in right:
            if NUM.match(s) and not u['points'].get('flat') and not re.search(r'(Inexperienced|Regular|Veteran):?\s+' + s + r'\b', joined):
                u['points']['flat'] = int(NUM.match(s).group(2))
        ltxt = ' '.join(s for _, s in left).strip()
        m = re.match(r'^(%s):\s*(.*)$' % '|'.join(map(re.escape, LABELS)), ltxt)
        if m:
            last_label = m.group(1).replace('Standard Weapon', 'Standard Weapons').replace('Weaponss', 'Weapons')
            last_label = 'Composition' if 'Composition' in last_label else last_label
            u['fields'][last_label] = m.group(2).strip()
        elif re.match(r'^(Movement|Advance|Rate:)', ltxt) or ltxt.startswith(('Whilst', 'Using', 'Not using',
                                                                              'Otherwise', 'Up to', 'Lumbering', 'Not Lumbering')) \
                or re.match(r'^(Rotate|N/A|\d+["”])', ltxt):
            last_label = 'Movement'
            u['fields'].setdefault('Movement', [])
            if not re.match(r'^(Advance\s+Run|Movement Rate:?|Movement|Rate:)$', ltxt):
                u['fields']['Movement'].append(re.sub(r'^(Movement Rate:|Rate:)\s*', '', ltxt))
        elif ltxt.startswith(('Quality:', 'Damage Value:', 'Morale Value:')):
            key, _, vals = ltxt.partition(':')
            toks = []
            for t in vals.split():
                if t.startswith('(') and toks:
                    toks[-1] += ' ' + t
                else:
                    toks.append(t)
            u['fields'][key] = toks
            last_label = None
        elif ltxt and last_label in ('Standard Weapons', 'Composition', 'Unit Type', 'Transport', 'Tow') \
                and not ltxt.startswith('Base Size'):
            u['fields'][last_label] += ' / ' + ltxt if last_label == 'Standard Weapons' else ' ' + ltxt
        i += 1
    if u['fields'].get('Unit Type', '').startswith('Team Leader'):
        # Errata in source: the Japanese Flamethrower Team prints its weapons under 'Unit Type'.
        u['fields']['Unit Type'] = 'Flamethrower Team'
    if 'Unit Type' not in u['fields'] and u['fields'].get('Composition', '').endswith('Vehicle'):
        u['fields']['Unit Type'] = u['fields'].pop('Composition')  # PDF labels it 'Unit Composition'
    if isinstance(u['fields'].get('Movement'), list):
        mv = [re.sub(r'^(Movement\s*|Advance\s+Run\s*)+', '', x).strip() for x in u['fields']['Movement']]
        mv = [re.sub(r'\s+', ' ', x) for x in mv if x]
        u['fields']['Movement'] = '; '.join(mv)
    # Sections.
    sections, cur, header = {}, None, None
    for l in body[i:]:
        m = SECTION.match(l)
        if m:
            cur = m.group(1).strip()
            cur = 'OPTIONS' if cur == 'OPTION' else cur  # a single option is headed 'OPTION'
            sections[cur] = {'header': l, 'lines': []}
            continue
        if cur:
            sections[cur]['lines'].append(l)
    # Table rows are bulleted or indented; a flush-left line without a bullet is the next
    # category title or description, so the section ends there.
    for k, v in sections.items():
        out = []
        for l in v['lines']:
            if l.strip() and not l[0].isspace() and '•' not in l:
                break
            out.append(l)
        v['lines'] = out
    for k, v in sections.items():
        if k == 'SPECIAL RULES':
            # A second column (e.g. HERO STATISTICS) can sit beside the rules and carry the text of
            # rules marked '(See right)': split the block at that column and read it separately.
            rm = re.search(r'\s{3,}(\S)', v['header'].rstrip()[len('SPECIAL RULES') + v['header'].find('SPECIAL RULES'):])
            rcol = (v['header'].find('SPECIAL RULES') + len('SPECIAL RULES') + rm.start(1)) if rm else None
            if rcol and re.search(r'–\s*\(See right\)', ' '.join(v['lines'])):
                rcol -= 2  # the right column's text can start a little left of its heading
                left = [l[:rcol] for l in v['lines']]
                right = ' '.join(l[rcol:].strip() for l in v['lines'] if l[rcol:].strip())
                right = re.sub(r'\b(Guts|Rift Mastery|Luck):\s*\d+', '', right)
                u['special_rules'] = parse_rules(left)
                for r in u['special_rules']:
                    if r['text'].strip('() ').lower() == 'see right':
                        m = re.search(re.escape(r['name']) + r'\s+–\s+(.*)$', right)
                        if m:
                            r['text'] = re.sub(r'\s+', ' ', m.group(1)).strip()
            else:
                u['special_rules'] = parse_rules(v['lines'])
        elif k.startswith('RIFT UNIT'):
            cond = re.search(r'\((.*)\)', k)
            rift = {'condition': cond.group(1).capitalize() if cond else None}
            left = []
            for x in v['lines']:
                x = re.split(r'\s{3,}(?:Guts|Rift Mastery|Luck):', x)[0]
                left.append(x.replace('•', ' ').strip())
            t = re.sub(r'\s+', ' ', ' '.join(left))
            t = re.sub(r'\bEnhancements?:\s*', '', t)
            t = re.sub(r'\bActive Rift\b(?! Enhancement)', 'Active Rift Enhancement:', t)
            parts = re.split(r'(Rift Dice:|Active Rift Enhancement:|Surging Bonus:|Exhausted Penalty:)', t)
            if parts[0].strip():
                rift['Notes'] = parts[0].strip()
            for lab, val in zip(parts[1::2], parts[2::2]):
                rift[lab.rstrip(':')] = val.strip()
            u['rift'] = rift
        elif k == 'HERO STATISTICS':
            pass
        elif k == 'OPTIONS':
            per_model = 'per model' in v['header']
            lc = v['header'].find('Limit')
            u['options'] = []
            # '* +3 if Tough Fighters Squad Upgrade taken' under a cost like '+4/+3*'
            notes = [re.match(r'^\*\s*([+\-–]?\d+)\s+if (.+?) Squad Upgrade taken', l.strip()) for l in v['lines']]
            note = next((n for n in notes if n), None)
            lines = [l for l, n in zip(v['lines'], notes) if not n]
            for it in group_bullets(lines):
                o = dict(parse_item(it, lc if lc > 0 else None), per_model=per_model)
                if note and o.get('starred'):
                    o['cost_if_upgrade'] = {'upgrade': note.group(2), 'cost': int(note.group(1).replace('–', '-'))}
                o.pop('starred', None)
                if 'choices' in o:  # "may take one of the following Hero stat points: Guts +10 / Luck +15"
                    for stat, c in o.pop('choices').items():
                        u['options'].append(dict(o, text=f'+1 {stat}', cost=c, exclusive_group=o['text']))
                    continue
                if 'alternatives' in o:  # "Add X or Y   +15 / +25" -> two exclusive options
                    m = re.match(r'^(Add (?:a |an )?)(.*?) or (?:a |an )?(.*)$', o['text'])
                    if m:
                        grp = o['text']
                        for name, c in zip((m.group(2), m.group(3)), o.pop('alternatives')):
                            u['options'].append(dict(o, text='Add ' + name, cost=c, exclusive_group=grp))
                        continue
                u['options'].append(o)
        elif 'UPGRADES' in k:
            u['upgrades'] = [parse_item(it) for it in group_bullets(v['lines'])]
    # Hero statistics live in the right column next to SPECIAL RULES.
    for l in body:
        for stat in ('Guts', 'Rift Mastery', 'Luck'):
            m = re.search(r'\b%s:\s+(\d+)' % stat, l)
            if m:
                u.setdefault('hero_stats', {})[stat] = int(m.group(1))
    # Hero stats sit in the right column beside special rules: drop them from rule text.
    for r in u.get('special_rules', []):
        r['text'] = re.sub(r'\s*(Guts|Rift Mastery|Luck):\s*\d+', '', r['text']).strip()
        r['name'] = re.sub(r'\s*(HERO STATISTICS|Guts|Rift Mastery|Luck):?\s*\d*', '', r['name']).strip()
    u['special_rules'] = [r for r in u.get('special_rules', []) if r['name']]
    return u


def parse_army_rules(layout_lines, stop=None):
    """Army special rules: a two-column page in the layout text. Read left column, then right."""
    try:
        s = next(i for i, l in enumerate(layout_lines) if 'ARMY SPECIAL RULES' in l)
    except StopIteration:
        return []
    e = next((i for i in range(s + 1, len(layout_lines))
              if re.match(r'^\s*(Special .*Platoons?|Heroes|HEROES|COMPANY COMMANDER)', layout_lines[i])), len(layout_lines))
    if stop is not None:
        e = min(e, stop)
    region = layout_lines[s + 1:e]
    starts = [m.start() for l in region for m in re.finditer(r'(?<=\s{3})\S', l) if m.start() > 40]
    split = min(starts) if starts else 999
    cols = [l[:split] for l in region] + [l[split:] for l in region]
    t = '\n'.join(cols)
    s = 0
    chunk = [l.strip() for l in t.split('\n')]
    chunk = [l for l in chunk if l and not FOOTER.search(l) and not re.fullmatch(r'\d+', l)]
    rules, cur = [], None
    for l in chunk:
        if l.upper() == l and re.search('[A-Z]{3}', l) and len(l) < 60:
            cur = {'name': l.title().replace("’S", "’s").replace("'S", "'s"), 'text': ''}
            rules.append(cur)
        elif cur:
            cur['text'] += (' ' if cur['text'] else '') + l
    for r in rules:
        r['text'] = r['text'].replace('- ', '-').strip()
    return rules


def parse_file(path, raw_path=None):
    lines = clean(open(path, encoding='utf-8').read().split('\n'))
    found = find_units(lines)
    units = []
    for k, (ni, ri, name) in enumerate(found):
        end = found[k + 1][0] if k + 1 < len(found) else len(lines)
        if ri >= end:
            end = found[k + 1][1]
        units.append(parse_unit(lines, name, ri, end))
        units[-1]['source_line'] = ri + 1
    army_rules = parse_army_rules(lines, found[0][0] if found else None)
    return {'army_rules': army_rules, 'units': units}


if __name__ == '__main__':
    out = {}
    for p in sys.argv[2:]:
        raw = p.replace('.txt', '.raw.txt')
        try:
            open(raw).close()
        except OSError:
            raw = None
        out[p.rsplit('/', 1)[-1]] = parse_file(p, raw)
    json.dump(out, open(sys.argv[1], 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
