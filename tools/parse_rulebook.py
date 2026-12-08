"""Pull the special rules text out of the Konflikt '47 rulebook into source/rulebook.json.

Usage: python3 tools/parse_rulebook.py RULEBOOK.pdf OUT.json

Each rule below is the text of one or more rulebook sections, found by printed page and
heading. A few rules run across a chart or a sub-heading, so they list every section that
belongs to them, in order.
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rulebook_text import sections  # noqa: E402

# name -> [(printed page, heading as printed), ...]
RULES = {
    # Unit Special Rules, pages 102-106
    'Augmented': [(102, 'Augmented')],
    'Deadly (X)': [(102, 'Deadly (X)')],
    'Engineers': [(102, 'Engineers')],
    'Fanatics': [(102, 'Fanatics')],
    'Fast': [(103, 'Fast')],
    'Fearless': [(103, 'Fearless')],
    'Flight': [(103, 'Flight')],
    'Fieldcraft': [(104, 'Fieldcraft')],
    'Green': [(104, 'Green')],
    'Hard to Kill': [(104, 'Hard to Kill')],
    'Heavy': [(104, 'Heavy')],
    'Horror': [(104, 'Horror')],
    'Infiltrator': [(104, 'Infiltrator')],
    'Large': [(104, 'Large')],
    'Shirkers': [(105, 'Shirkers')],
    'Sniper': [(105, 'Sniper')],
    'Stubborn': [(106, 'Stubborn')],
    'Tank Hunters': [(106, 'Tank Hunters')],
    'Tough Fighters': [(106, 'Tough Fighters')],
    'Wide Formation': [(106, 'Wide Formation')],
    # Vehicle Special Rules, pages 128-130
    'Amphibious': [(128, 'Amphibious')],
    'Armoured All Round': [(128, 'Armoured All Round')],
    'Command Vehicle': [(128, 'Command Vehicle')],
    'Fast (Vehicle)': [(128, 'Fast')],
    'Jump': [(128, 'Jump')],
    'Medical Vehicle': [(129, 'Medical Vehicle')],
    'Multi-legged': [(129, 'Multi-legged')],
    'Open-topped': [(129, 'Open-topped')],
    'Recce': [(129, 'Recce'), (129, 'Escape Reaction')],
    'Reinforced Front Armour': [(130, 'Reinforced Front Armour')],
    'Single-Crew Walker': [(130, 'Single-Crew Walker')],
    'Slow': [(130, 'Slow')],
    'Turn on the Spot': [(130, 'Turn on the Spot')],
    'Two-Legged': [(130, 'Two-Legged')],
    # Headquarters and Artillery
    'Medic': [(95, 'Medics'), (95, 'Rift Units')],
    'Flak': [(96, 'Flak'), (97, 'Air Strike Chart'), (97, 'Warplane type Chart')],
    'Gun Shield': [(108, 'Gun Shields')],
    # Weapon Special Rules, pages 77-85
    'Anti-Tank Gun': [(77, 'Anti-Tank Gun')],
    'Anti-tank Launchers': [(77, 'Anti-Tank Launchers')],
    'Assault': [(77, 'Assault')],
    'Fixed': [(78, 'Fixed')],
    'Flamethrower': [(79, 'Flamethrower')],
    'HE': [(80, 'HE (High Explosive)'), (80, 'HE Weapons'), (81, 'Multiple HE Shots')],
    'Howitzer': [(81, 'Howitzer')],
    'Indirect Fire': [(82, 'Indirect Fire')],
    'Mode': [(83, 'Mode')],
    'Rift Weapon': [(83, 'Rift Weapon')],
    'Corrosive (DX)': [(83, 'Rift Weapon Ability – Corrosive (DX)')],
    'Crush': [(83, 'Rift Weapon Ability – Crush')],
    'Gravity Pulse': [(83, 'Rift Weapon Ability – Gravity Pulse')],
    'Hyper Velocity': [(84, 'Rift Weapon Ability – Hyper Velocity')],
    'Shockwave': [(84, 'Rift Weapon Ability – Shockwave')],
    'Tesla Arc (X)': [(84, 'Rift Weapon Ability – Tesla Arc (X)')],
    'Shaped Charge': [(85, 'Shaped Charge')],
    'Team Weapon': [(85, 'Team Weapon')],
}

WEAPON_RULES = {'Anti-Tank Gun', 'Anti-tank Launchers', 'Assault', 'Fixed', 'Flamethrower', 'HE', 'Howitzer',
                'Indirect Fire', 'Mode', 'Rift Weapon', 'Corrosive (DX)', 'Crush', 'Gravity Pulse',
                'Hyper Velocity', 'Shockwave', 'Tesla Arc (X)', 'Shaped Charge', 'Team Weapon'}


def norm(s):
    return re.sub(r'\s+', ' ', s).strip().lower()


def main(pdf, out):
    secs = sections(pdf, 70, 135)
    index = {}
    for s in secs:
        index.setdefault((s['page'], norm(s['title'])), s)
    rules, missing = {}, []
    for name, parts in RULES.items():
        texts = []
        for page, heading in parts:
            s = index.get((page, norm(heading)))
            if s is None or not s['text']:
                missing.append(f'{name}: {heading} (p{page})')
                continue
            texts.append(s['text'])
        # a section that breaks mid-sentence at a chart continues in the next one
        text = ''
        for t in texts:
            if text:
                text += '\n\n' if re.search(r'[.!?:)’”]$', text) else ' '
            text += t
        rules[name] = {'text': text.strip(), 'page': parts[0][0], 'weapon': name in WEAPON_RULES}
    if missing:
        sys.exit('Rulebook sections not found:\n  ' + '\n  '.join(missing))
    json.dump(rules, open(out, 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    print(len(rules), 'rules')


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
