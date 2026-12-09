# Konflikt '47 (2nd Edition) – BattleScribe / New Recruit data

Community data for Warlord Games' *Konflikt '47* (2025 edition), generated from the
free army lists published in **November 2026**:

| Catalogue | Source PDF | Units |
|---|---|---|
| `Axis.cat` | K47_Army-List_Axis_NOV_2026 | 60 |
| `British_Commonwealth.cat` | K47_Army-List_British-Commonwealth_NOV_2026 | 50 |
| `Empire_of_Japan.cat` | K47_Army-List_Japan_NOV_2026 | 41 |
| `Soviet_Bloc.cat` | K47_Army-List_Soviet_NOV_2026 | 42 |
| `United_States.cat` | K47_Army-List_US_NOV_2026 | 58 |

Weapon profiles come from Warlord's free **Konflikt '47 Quick Reference** (7 October 2025, v2). Special rules text
and the Force Selection (Platoon) rules come from the **Konflikt '47 rulebook** (2025).

**This repository holds Warlord Games' rules text and must stay private.** The army lists are licensed for personal
use only and the rulebook is a paid product. `./build.sh --public` builds a copy without the text.

Game system: `Konflikt_47_2e.gst`. The data files sit at the top level of the repo, following the BSData template. Built from scratch, not from the first-edition BSData files.

## What's in it

- Every unit with Requisition Points per quality (Inexperienced / Regular / Veteran) or its flat cost
- Unit profile: type, composition, base size, standard weapons, movement, Damage Value and Morale per quality
- Hero statistics (Guts, Rift Mastery, Luck) and Rift Unit profiles (Rift dice and named enhancement)
- Options with costs and limits: extra models (priced by the squad's quality), weapon swaps, and add-ons
- Squad and team upgrades, priced per model: they include the base models plus each extra model taken
- Army special rules and each unit's own special rules, with their full text from the army list
- Every rulebook special rule a unit or weapon uses (Fast, Fearless, Deadly (X), Recce, Team, HE, Tesla Arc and so
  on, 55 in all) with its full text and page. Each unit lists the rules carried by its weapons too
- 58 weapon profiles (Range, Shots, Pen, Special Rules) from the Quick Reference charts, plus close-combat weapons
  (Combat Blade, Teeth and Claws, Talons…) and weapons printed only in the army lists (Energy Projections, Medium
  Radium Cannon). They're linked to each unit's standard weapons and to the weapon each option adds
- A unit's base models are counted (e.g. a Stahltruppen Squad is 3 models plus any extras)
- **Platoons.** Each Platoon type is a force: Assault, Heavy Weapons, Artillery, Engineer, Armoured, Armoured Walker
  and Recce Infantry Platoons, and Company Command. Each enforces its selector's minimums and maximums, one Hero per
  Platoon, one Transport per Infantry (or Artillery) unit, and no more of any other Platoon type than Assault
  Platoons. Walkers and vehicles have a *Platoon Command Vehicle* upgrade (+10) for Armoured Platoons.

## Not in it yet

- **Special Platoons** from each army list (e.g. the US Firefly Platoon, the Axis Totenrotte).
- **Platoon rules the data doesn't check:** that Engineer Platoon squads have the Engineers rule, transport
  capacity, Recce on Recce Platoon transports, and Heroes filling a Platoon Commander slot. Each Platoon's rule
  text says what isn't checked.
- **Other constraints:** "No Mixed Quality" is followed for pricing but not checked, and
  "(only if Engineers option taken)"-style dependencies and per-quality availability are not checked.
- **Walker Close Quarters**: arm-mounted weapons such as the Walker Combat Blade use the rulebook's Walker rules and
  have no profile.

## Checks and releases

Every push and pull request runs `.github/workflows/ci.yml`, which calls `tools/validate.sh`: BattleScribe 2.03 schema
validation, unique ids and resolvable references, and the sample build costs.

The BSData template's GitHub Actions (`check-datafiles`, `publish-catpkg`) are no longer available: the BSData
organisation on GitHub has no public repositories as of November 2026. How New Recruit now picks up community data
is being confirmed with the New Recruit community, so the repo has no release packaging yet.

## Rebuilding

Needs `pdftotext` (poppler), Python 3 and PyMuPDF (`pip install pymupdf`). Put the army list PDFs, the Quick
Reference PDF and `Konflikt_47_Core_Rulebook_2025.pdf` in `source/`, then:

```bash
./build.sh            # full text, for this private repo
./build.sh --public   # without Warlord's text
```

Pipeline: `pdftotext -layout` → `tools/parse_lists.py` (PDF text → `source/units.json`) →
`tools/parse_weapons.py` (Quick Reference → `source/weapons.json`) → `tools/parse_rulebook.py` (rulebook →
`source/rulebook.json`, reading the two-column pages with `tools/rulebook_text.py`) → `tools/generate.py` (JSON → `.gst`/`.cat`,
weapon names matched by `tools/weapons.py`) → `tools/validate.sh` (schema, then `tools/check_refs.py` for unique IDs and resolvable references, then
`tools/simulate.py`, which prices sample builds from the XML and compares them with hand-totalled PDF costs).
IDs come from a hash of each unit's and option's name, so they don't change between rebuilds; existing
rosters keep working when the points change.


### Fixes applied to the source

- Japan, Flamethrower Team: the PDF prints the team's weapons under *Unit Type*. The parser sets the type to *Flamethrower Team*.
- Rules beside a second column (Kimura's *Energy Projections – (See right)*) take their text from that column.
- Japanese names: the PDF font drops macrons (*Onryō* comes out as "ONRYO-"). The generator fixes these names.
