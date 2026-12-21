"""Errata from Warlord's Konflikt '47 FAQ & Errata (v1.5, December 2026), applied to the rulebook rule text.

Only the entries that change a rule this data carries are here. Errata for rulebook sections the data doesn't
hold (pages 57, 64, 68, 87, 94, 98, 118, 138, 146 and 147) have nothing to change.

generate.py applies these to source/rulebook.json as it loads it, so a rebuild from the rulebook PDF keeps them.
Each change names the exact text it replaces: if the rulebook text no longer matches, the build stops.
"""
ERRATA_VERSION = 'v1.5, December 2026'

_FLIGHT_AMBUSH = ('Units using Flight can be targeted by Ambush Fire as normal, but may usually only be subject to an '
                  'Ambush Charge at the beginning or end of their move; i.e., they either begin or end their movement '
                  'within 6" of an enemy unit on Ambush. The exception is if the Ambushing unit also has the Flight '
                  'special rule, in which case it may interrupt a unit moving using Flight at any point if it comes '
                  'within 6".')
_JUMP_AMBUSH = ('Units using Jump can be targeted by Ambush Fire as normal, but may usually only be subject to an '
                'Ambush Charge at the beginning or end of their move; i.e., they either begin or end their movement '
                'within 6" of an enemy unit on Ambush. The exception is if the Ambushing unit has the Flight special '
                'rule, in which case it may interrupt a unit moving using Jump at any point if it comes within 6".')

# rule -> [(old text, new text)]; old None means "add new as a paragraph after paragraph N" (new = (N, text))
CHANGES = {
    'Flamethrower': [  # page 79
        ('it is multiplied into D6 hits (or D6+1 hits in the case of a Vehicle-mounted Flamethrower).',
         'it is multiplied into D6 hits in the case of an Infantry Flamethrower, or D6+1 hits in the case of a '
         'Vehicle Flamethrower.'),
        ('After a model fires an Infantry Flamethrower, roll a D6.',
         'After an Infantry model fires an Infantry Flamethrower, roll a D6.'),
    ],
    'Hyper Velocity': [  # page 84
        ('(i.e. the second attack does not benefit from Hyper Velocity).',
         '(i.e. the second attack does not benefit from Hyper Velocity), with the exception that it also ignores '
         'Cover Saves.'),
    ],
    'Shaped Charge': [  # page 85
        ('so they never gain the +1 Pen for Point-blank range.', 'so their Pen is not modified by range.'),
    ],
    'Deadly (X)': [  # page 102
        ('When in Close Quarters combat, Deadly models roll X number of dice as indicated in brackets to damage.',
         'When in Close Quarters combat, Deadly (X) models roll X number of dice as indicated in brackets to damage '
         'Infantry or Artillery units, or X number of dice as indicated in brackets to hit Vehicle units.'),
    ],
    'Tough Fighters': [  # page 106
        ('When Tough Fighters are fighting at Close Quarters they roll 1 additional die when rolling for damage.',
         'When Tough Fighters are fighting at Close Quarters against Infantry or Artillery units they roll '
         '1 additional die when rolling for damage.'),
    ],
    'Flight': [(None, (2, _FLIGHT_AMBUSH))],  # page 103
    'Jump': [(None, (2, _JUMP_AMBUSH))],  # page 128
}


def apply(rules):
    """Apply CHANGES to {name: {'text', ...}} in place."""
    for name, changes in CHANGES.items():
        if name not in rules:
            continue
        text = rules[name]['text']
        for old, new in changes:
            if old is None:
                n, para = new
                if para in text:
                    continue
                paras = text.split('\n\n')
                text = '\n\n'.join(paras[:n] + [para] + paras[n:])
            elif new not in text:
                if old not in text:
                    raise SystemExit(f'Errata for {name}: text not found: {old!r}')
                text = text.replace(old, new, 1)
        rules[name]['text'] = text
    return rules
