"""Parse the weapons charts from Warlord's Konflikt '47 Quick Reference (Oct 2025, pdftotext -layout).

Usage: python3 parse_weapons.py QUICKREF.txt OUT.json
Writes [{"name", "chart", "Range", "Shots", "Pen", "Special Rules"}]; weapons with several modes get one
profile per mode, named "<weapon> (<mode>)"."""
import json
import re
import sys

ROW = re.compile(r'^\s*(?P<name>.*?)\s{2,}(?P<range>(?:\d+(?:-\d+)?"(?: \(\d+-\d+"\))?))\s+(?P<shots>\d+\*?)\s+(?P<pen>[+\-–]\d+|–|HE)(?:\s+(?P<sr>.*))?$')
MODE = re.compile(r'^\s*(?P<base>.*?)\s*– (?P<mode>[^–]+?)$')


def parse(lines):
    out, chart, last_base = [], None, None
    pending = ''  # special-rule text printed on the line above a row (wrapped cells)
    for l in lines:
        h = re.match(r'^\s*Weapons Chart – (.+?)\s*$', l)
        if h:
            chart, last_base = h.group(1), None
            continue
        if chart is None:
            continue
        if re.match(r'^\s*(Rift Weapons Against|Rift Weapon Abilities|\* Shots)', l):
            if 'Shots halved' not in l:
                chart = None
            continue
        m = ROW.match(l)
        if not m:
            s = l.strip()
            if s and not s.startswith(('Type', 'Permis', 'KONFLIKT')) and len(l) - len(l.lstrip()) > 40:
                if out and out[-1].get('_open'):
                    out[-1]['Special Rules'] += ' ' + s
                    out[-1]['_open'] = False
                else:
                    pending = s
            continue
        name = m.group('name').strip()
        mm = MODE.match(name)
        if mm and mm.group('base'):
            last_base, mode = mm.group('base').strip(), mm.group('mode').strip()
            name = f'{last_base} ({mode})'
        elif mm and last_base:
            name = f"{last_base} ({mm.group('mode').strip()})"
        elif name.startswith('–') and last_base:
            name = f"{last_base} ({name.lstrip('– ').strip()})"
        else:
            last_base = None
        own = (m.group('sr') or '').strip()
        # A row whose Special Rules cell wraps prints it above and below the row, with the row's own cell empty.
        sr = pending if not own else own
        pending = ''
        for o in out:
            o.pop('_open', None)
        out.append({'name': name, 'chart': chart, 'Range': m.group('range'), 'Shots': m.group('shots'),
                    'Pen': m.group('pen').replace('–', '-') if m.group('pen') != '–' else '-',
                    'Special Rules': sr if sr != '–' else '-', '_open': not own})
    for o in out:
        o.pop('_open', None)
    return out


if __name__ == '__main__':
    lines = open(sys.argv[1], encoding='utf-8').read().replace('\f', '').split('\n')
    weapons = parse(lines)
    json.dump(weapons, open(sys.argv[2], 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    for w in weapons:
        print(f"{w['chart'][:14]:14} {w['name']:45} {w['Range']:14} {w['Shots']:4} {w['Pen']:4} {w['Special Rules']}")
