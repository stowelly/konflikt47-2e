"""Match weapon names as written in the army lists to profiles from the Quick Reference weapons charts."""
import re

# (pattern, chart names). Longer, more specific patterns come first; each match masks its text so
# e.g. "Assault Rifle" is not matched again as "Rifle".
ALIASES = [
    # Weapons defined in the army lists themselves rather than the Quick Reference (see EXTRA below).
    (r'Medium Radium Cannons?', ['Medium Radium Cannon']),
    (r'Energy Projections', ['Energy Projections']),
    (r'Walker Combat Blades?', []),               # a Walker's Arm: rulebook Walker Close Quarters rules apply
    (r'Teeth and Claws', ['Teeth and Claws']),
    (r'(?:Close )?Combat Blades?', ['Combat Blade']),
    (r'Medical Implements \(\+1 Pen', ['Medical Implements']),
    (r'Various Close Combat Weapons', ['Various Close Combat Weapons']),
    (r'Talons', ['Talons']),
    (r'Teeth', ['Teeth']),
    (r'Fists', ['Fists']),
    (r'Thompson M1X1/2s?', ['Thompson M1X1/2 (Normal)', 'Thompson M1X1/2 (E-Slug)']),
    (r'Schwarzlicht P 08SzL Luger', ['Schwarzlicht P 08SzL Luger']),
    (r'Schwarzlicht MP 40SzL Schmeisser', ['Schwarzlicht MP 40SzL Schmeisser']),
    (r'PTRS-46 Pulya-Poykbi', ['PTRS-46 Pulya-Poykbi (Mode a)', 'PTRS-46 Pulya-Poykbi (Mode b)']),
    (r'ROKS-6 Plamya-Poykbi', ['ROKS-6 Plamya-Poykbi (Mode a)', 'ROKS-6 Plamya-Poykbi (Mode b)']),
    (r'DPM Pulemet-Poykbi', ['DPM Pulemet-Poykbi (Mode a)', 'DPM Pulemet-Poykbi (Mode b)']),
    (r'Heavy Tesla Rifles?', ['Heavy Tesla Rifle (Charge mode)', 'Heavy Tesla Rifle (Pulse mode)']),
    (r'M177 Dual Tesla Cannon', ['M177 Dual Tesla Cannon']),
    (r'M21 Light Tesla Cannons?', ['M21 Light Tesla Cannon']),
    (r'M17 Tesla Cannons?', ['M17 Tesla Cannon']),
    (r'Radium Revolver', ['Radium Revolver']),
    (r'Meteor Launcher', ['Meteor Launcher']),
    (r'Maschinen Schwere', ['Maschinen Schwere']),
    (r'Schwerefeld Projektor', ['Schwerefeld Projektor']),
    (r'(?:Light )?Schienenkanone', ['Schienenkanone']),
    (r'Zvukovoy Avtomat \(Vehicle\)', ['Zvukovoy Avtomat (Vehicle)']),
    (r'Zvukovoy Avtomat', ['Zvukovoy Avtomat']),
    (r'Zvukovoy Proeyektor', ['Zvukovoy Proeyektor']),
    (r'Type 10 Shiboru Rifles?', ['Type 10 Shiboru Rifle']),
    (r'Type 61 Light Shiboru Cannons?', ['Type 61 Light Shiboru Cannon']),
    (r'Type 99 Shiboru Cannons?', ['Type 99 Shiboru Cannon']),
    (r'Super[- ]heavy Anti-tank Guns?', ['Super-heavy AT Gun']),
    (r'Heavy Anti-tank Guns?', ['Heavy AT Gun']),
    (r'Medium Anti-tank Guns?', ['Medium AT Gun']),
    (r'Light Anti-tank Guns?', ['Light AT Gun']),
    (r'Heavy Automatic Cannons?', ['Heavy Automatic Cannon']),
    (r'Light Automatic Cannons?', ['Light Automatic Cannon']),
    (r'(?:Light|Medium|Heavy) Howitzer', None),     # same name in the chart
    (r'(?:Light|Medium|Heavy) Mortar', None),
    (r'(?:Light|Medium|Heavy) Rocket System', None),
    (r'Grenade Launcher', ['Rifle Grenade', 'AT Rifle Grenade']),
    (r'AT Rifle Grenades?', ['AT Rifle Grenade']),
    (r'Rifle Grenades?', ['Rifle Grenade']),
    (r'Anti-tank Rifles?', ['Anti-tank Rifle']),
    (r'Super Bazookas?|Panzerschrecks?', ['Panzerschreck / Super Bazooka']),
    (r'Bazookas?', ['Bazooka']),
    (r'PIATs?', ['PIAT (Projector, Infantry, Anti-Tank)']),
    (r'Panzerfausts?|ATRDs?|RPG-1s?|PRIAMs?', ['Panzerfaust / RPG-1 / ATRD / PRIAM']),
    (r'Vehicle Flamethrower|Flamethrower \(Vehicle\)', ['Flamethrower (Vehicle)']),
    (r'(?:Infantry )?Flamethrowers?', ['Flamethrower (Infantry)']),
    (r'Heavy Machine Guns?|HMGs?', ['Heavy Machine Gun (HMG)']),
    (r'Medium Machine Guns?|MMGs?', ['Medium Machine Gun (MMG)']),
    (r'Light Machine Guns?|LMGs?', ['Light Machine Gun (LMG)']),
    (r'StG 44Zs?', ['StG 44Z']),
    (r'Assault Rifles?', ['Assault Rifle']),
    (r'Automatic Rifles?', ['Automatic Rifle']),
    (r'Submachine Guns?|SMGs?', ['Submachine Gun (SMG)']),
    (r'Pistols?', ['Pistol']),
    (r'Rifles?', ['Rifle']),
]
CQ = 'Close Quarters only'
# name -> profile, for weapons printed in the army lists (December 2026); Pen is the Close Quarters bonus.
EXTRA = {
    'Medium Radium Cannon': {'Range': '30"', 'Shots': '1', 'Pen': '+5',
                             'Special Rules': 'Team, Fixed, Anti-tank Gun, HE (1"), Rift Weapon; Corrosive D3'},
    # DM-40 Molot option (December 2026): the vehicle-mounted version has a range of 12" rather than 6"
    'Zvukovoy Avtomat (Vehicle)': {'Range': '12"', 'Shots': '3', 'Pen': '+1',
                                   'Special Rules': 'Assault, Rift Weapon; Shockwave'},
    'Energy Projections': {'Range': '6"', 'Shots': '3', 'Pen': '+3', 'Special Rules': 'Assault, Rift Weapon'},
    'Combat Blade': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '+1', 'Special Rules': CQ},
    'Teeth and Claws': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '+2', 'Special Rules': CQ},
    'Teeth': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '+1', 'Special Rules': CQ},
    'Talons': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '+1', 'Special Rules': CQ},
    'Medical Implements': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '+1', 'Special Rules': CQ},
    'Various Close Combat Weapons': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '+1', 'Special Rules': CQ},
    'Fists': {'Range': 'Close Quarters', 'Shots': '–', 'Pen': '–', 'Special Rules': CQ + '; no Pen bonus'},
}

COMPILED = [(re.compile(r'\b(?:' + p + r')(?![\w-])', re.I), names) for p, names in ALIASES]


def match(text):
    """Return chart weapon names mentioned in text, in order of first appearance."""
    found = []
    text = text or ''
    for rx, names in COMPILED:
        for m in rx.finditer(text):
            if names is None:
                names_here = [m.group(0).title().replace('System', 'System')]
            else:
                names_here = names
            found.append((m.start(), names_here))
        text = rx.sub(lambda m: '#' * len(m.group(0)), text)
    out = []
    for _, names in sorted(found, key=lambda x: x[0]):
        for n in names:
            if n not in out:
                out.append(n)
    return out


def option_weapons(text):
    """Weapons an option adds: the part after 'with'/'Add', or after 'take', not the weapon being replaced."""
    text = re.split(r'\s[–—]\s', text or '')[0]  # leave out a note after a dash ('… – A Vehicle-mounted X has …')
    m = re.search(r'\b(?:with|Add|take|takes|gain)\b(.*)', text, re.I)
    return match(m.group(1)) if m else []
