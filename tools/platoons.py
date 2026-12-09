"""Force Selection (Konflikt '47 rulebook, pages 164-171) as data for the generator.

Every unit gets one *slot* category (its primary category, which the platoons below link to)
and any number of *count* categories used for "any mix" limits and for transport allowances.
A platoon is a force entry: the slot categories it links are the units it may take, and each
link's min/max is the platoon selector's limit.
"""
import re

# Slot categories (primary). Order is the order New Recruit lists them in.
SLOTS = ['Company Commander', 'Hero (may be Company Commander)', 'Hero', 'Platoon Commander', 'Basic Infantry Squad', 'Advanced Infantry Squad',
         'Specialist Infantry Squad', 'Medic', 'Forward Observer', 'Sniper Team', 'Anti-tank Team',
         'Light Mortar Team', 'Mortar Team', 'Machine Gun Team', 'Flamethrower Team',
         'Field Artillery, Anti-aircraft, or Anti-tank Gun', 'Armoured Walker', 'Vehicle',
         'Transport Vehicle or Tow']

# Count categories (secondary).
ANY_HERO = 'Hero (any)'
ADV_SPEC = 'Specialist or Advanced Infantry Squad'
BASIC_ADV = 'Basic or Advanced Infantry Squad'
INF_SQUAD = 'Infantry Squad'
MG_MORTAR = 'Machine Gun or Mortar Team'
ARMOURED = 'Armoured Walker or Vehicle'
INF_OR_ART = 'Infantry or Artillery unit'
INF_UNIT = 'Infantry unit'
HQ_SLOT = 'Company Commander (any)'
HERO_CC = 'Hero (may be Company Commander)'  # a slot: these Heroes can join a Platoon or lead Company Command
COUNTS = [ANY_HERO, HQ_SLOT, ADV_SPEC, BASIC_ADV, INF_SQUAD, MG_MORTAR, ARMOURED, INF_OR_ART, INF_UNIT]


def slot_for(unit_type):
    """(slot, [count categories]) for an army list Unit Type."""
    t = unit_type
    if t.startswith('Hero'):
        if 'Company Commander' in t:
            return HERO_CC, [ANY_HERO, HQ_SLOT]
        return 'Hero', [ANY_HERO]
    if t.startswith(('Company Commander', 'Commissar', 'Inspirational Officer')):
        return 'Company Commander', [HQ_SLOT]
    if t.startswith('Platoon Commander'):
        return 'Platoon Commander', [INF_UNIT, INF_OR_ART]
    if t.startswith('Basic Infantry'):
        return 'Basic Infantry Squad', [BASIC_ADV, INF_SQUAD, INF_UNIT, INF_OR_ART]
    if t.startswith('Advanced Infantry'):
        return 'Advanced Infantry Squad', [ADV_SPEC, BASIC_ADV, INF_SQUAD, INF_UNIT, INF_OR_ART]
    if t.startswith(('Specialist Infantry', 'Heroic Specialist Infantry')):
        return 'Specialist Infantry Squad', [ADV_SPEC, INF_SQUAD, INF_UNIT, INF_OR_ART]
    for prefix, slot in (('Medic', 'Medic'), ('Forward Observer', 'Forward Observer'),
                         ('Sniper Team', 'Sniper Team'), ('Anti-tank Team', 'Anti-tank Team'),
                         ('Flamethrower Team', 'Flamethrower Team')):
        if t.startswith(prefix):
            return slot, [INF_UNIT, INF_OR_ART]
    if t.startswith('Light Mortar Team'):
        return 'Light Mortar Team', [MG_MORTAR, INF_UNIT, INF_OR_ART]
    if t.startswith('Mortar Team'):
        return 'Mortar Team', [MG_MORTAR, INF_UNIT, INF_OR_ART]
    if t.startswith('Machine Gun Team'):
        return 'Machine Gun Team', [MG_MORTAR, INF_UNIT, INF_OR_ART]
    if t.startswith(('Anti-tank Gun', 'Field Artillery', 'Anti-aircraft Gun')):
        return 'Field Artillery, Anti-aircraft, or Anti-tank Gun', [INF_OR_ART]
    if re.match(r'(Scout|Light|Medium|Heavy|Super-heavy) Walker', t):
        return 'Armoured Walker', [ARMOURED]
    if t.startswith('Transport Vehicle'):
        return 'Transport Vehicle or Tow', []
    if re.match(r'(Light|Medium|Heavy|Super-heavy) Tank|Medium Emplacement|Armoured Car|Anti-aircraft Vehicle|'
                r'Tank Destroyer|Assault Gun|Self-propelled', t):
        return 'Vehicle', [ARMOURED]
    return None, []


# Platoon selectors. 'cats' maps a category to (min, max); max None means no limit.
# 'transport' names the count category whose units each allow one Transport Vehicle or Tow.
PLATOONS = [
    {'name': 'Assault Platoon', 'page': 168, 'cats': {
        'Platoon Commander': (1, 1), ADV_SPEC: (2, 4), INF_SQUAD: (2, 4),
        'Basic Infantry Squad': (0, 2), 'Advanced Infantry Squad': (0, 4), 'Specialist Infantry Squad': (0, 4),
        'Medic': (0, 1), 'Forward Observer': (0, 1), 'Sniper Team': (0, 1), 'Anti-tank Team': (0, 1),
        'Light Mortar Team': (0, 2)}, 'transport': INF_OR_ART,
     'summary': 'Mandatory: 1 Platoon Commander; 2 Specialist or Advanced Infantry Squads (any mix). Optional: '
                '0–2 Specialist, Advanced or Basic Infantry Squads (any mix); 0–1 Medic; 0–1 Forward Observer; '
                '0–1 Sniper Team; 0–1 Anti-tank Team; 0–2 Light Mortar Teams; 0–1 Transport Vehicle or Tow per '
                'Infantry or Artillery unit in the Platoon.'},
    {'name': 'Heavy Weapons Platoon', 'page': 169, 'cats': {
        'Platoon Commander': (1, 1), MG_MORTAR: (2, 8), 'Machine Gun Team': (0, 5),
        'Light Mortar Team': (0, 5), 'Mortar Team': (0, 5), 'Anti-tank Team': (0, 3)}, 'transport': INF_OR_ART,
     'summary': 'Mandatory: 1 Platoon Commander; 2 Machine Gun Teams or Mortar Teams (any mix). Optional: '
                '0–3 Machine Gun Teams; 0–3 Mortar Teams; 0–3 Anti-tank Teams; 0–1 Transport Vehicle or Tow per '
                'Infantry or Artillery unit in the Platoon.'},
    {'name': 'Artillery Platoon', 'page': 169, 'cats': {
        'Platoon Commander': (1, 1), 'Field Artillery, Anti-aircraft, or Anti-tank Gun': (1, 4)},
     'transport': INF_OR_ART,
     'summary': 'Mandatory: 1 Platoon Commander; 1 Field Artillery, Anti-aircraft, or Anti-tank Gun. Optional: '
                '0–3 Field Artillery, Anti-aircraft, or Anti-tank Guns; 0–1 Transport Vehicle or Tow per Infantry '
                'or Artillery unit in the Platoon.'},
    {'name': 'Engineer Platoon', 'page': 169, 'cats': {
        'Platoon Commander': (1, 1), BASIC_ADV: (2, 4), 'Basic Infantry Squad': (0, 4),
        'Advanced Infantry Squad': (0, 4), 'Flamethrower Team': (0, 3)}, 'transport': INF_UNIT,
     'summary': 'Mandatory: 1 Platoon Commander; 2 Basic or Advanced Infantry Squads (any mix), which must have '
                'the Engineers special rule. Optional: 0–2 Basic or Advanced Infantry Squads (any mix), which must '
                'have the Engineers special rule; 0–3 Flamethrower Teams; 0–1 Transport Vehicle or Tow per Infantry '
                'unit in the Platoon. Not checked here: that the squads have the Engineers special rule.'},
    {'name': 'Armoured Platoon', 'page': 170, 'cats': {
        ARMOURED: (2, 5), 'Armoured Walker': (0, 5), 'Vehicle': (0, 5)}, 'transport': None,
     'summary': 'Mandatory: 1 Platoon Command Vehicle and 1 Vehicle, each from: Armoured Walker, Tank, Tank '
                'Destroyer, Assault Gun, Self-propelled Artillery, Anti-aircraft Vehicle, Armoured Car. Optional: '
                '0–3 Vehicles from the same list. If the Vehicle chosen as Platoon Command Vehicle does not have '
                'the Command Vehicle special rule, it costs an additional +10 Requisition Points and gains the '
                'Command Vehicle special rule (take the Platoon Command Vehicle upgrade on it).'},
    {'name': 'Armoured Walker Platoon', 'page': 170, 'cats': {
        'Armoured Walker': (1, 4), ARMOURED: (1, 4), 'Vehicle': (0, 1), BASIC_ADV: (0, 2),
        'Basic Infantry Squad': (0, 2), 'Advanced Infantry Squad': (0, 2), 'Specialist Infantry Squad': (0, 1),
        'Anti-tank Team': (0, 1)}, 'transport': INF_UNIT,
     'summary': 'Mandatory: 1 Armoured Walker (must be a Platoon Command Walker if any optional units are chosen). '
                'Optional: 0–2 Armoured Walkers; 0–1 Vehicle from: Armoured Walker, Tank, Tank Destroyer, Assault '
                'Gun, Self-propelled Artillery, Anti-aircraft Vehicle, Armoured Car; 0–2 Basic or Advanced Infantry '
                'Squads (any mix); 0–1 Specialist Infantry Squad; 0–1 Anti-tank Team; Transport Vehicles, 1 per '
                'Infantry unit. If the Walker chosen as Platoon Command Walker does not have the Command Vehicle '
                'special rule, it costs an additional +10 Requisition Points and gains the Command Vehicle special '
                'rule (take the Platoon Command Vehicle upgrade on it). The Platoon must include enough Transport '
                'Vehicles and/or Tows to transport all models in its Infantry units, up to one Transport Vehicle '
                'per Infantry unit; units with the Fast and/or Flight special rules do not need transport. '
                'Not checked here: the Command Walker and the transport capacity.'},
    {'name': 'Recce Infantry Platoon', 'page': 171, 'cats': {
        'Platoon Commander': (1, 1), BASIC_ADV: (1, 4), 'Basic Infantry Squad': (0, 4),
        'Advanced Infantry Squad': (0, 4), 'Specialist Infantry Squad': (0, 1), 'Forward Observer': (0, 1),
        'Anti-tank Team': (0, 1)}, 'transport': INF_UNIT,
     'summary': 'Mandatory: 1 Platoon Commander; 1 Basic or Advanced Infantry Squad. Optional: 0–3 Basic or '
                'Advanced Infantry Squads (any mix); 0–1 Specialist Infantry Squad; 0–1 Forward Observer; 0–1 '
                'Anti-tank Team; Transport Vehicles, 1 per Infantry unit. The Platoon must include enough Transport '
                'Vehicles and/or Tows to transport all models in its Infantry units, up to one per Infantry unit; '
                'units with the Fast and/or Flight special rules do not need transport. All Transport Vehicles must '
                'have the Recce special rule, or be given it at +10 Requisition Points each, even if their entry '
                'does not normally allow it. Not checked here: the transport capacity and the Recce requirement.'},
]

COMPANY_HQ = {'name': 'Company Command', 'page': 166, 'cats': {HQ_SLOT: (1, 1)},
              'summary': 'A force can include a single Company Commander, who is not part of any Platoon. This can '
                         'often be a Hero model or Rift unit, as indicated in the relevant Army List entries.'}

FORCE_NOTES = [
    ('Force Structure', 'A force must comprise any number of Platoons, so long as their total Requisition Points do '
     'not exceed the agreed limit. The first Platoon must be an Assault Platoon with at least its minimum '
     'requirements. A force can only include as many of any other Platoon type as it includes Assault Platoons.'),
    ('Heroes', 'A single Hero may be attached to each Platoon. If the Hero is designated as a Platoon Commander in '
     'its Army List entry, they may fill that role in the Platoon structure; otherwise they are seconded to the '
     'Platoon and do not fill a slot.'),
    ('Transport Vehicles', 'Unless otherwise noted, one Transport Vehicle may be included in any Platoon for every '
     'Infantry and Artillery unit in the Platoon.'),
]
