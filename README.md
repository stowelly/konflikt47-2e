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

Weapon profiles come from Warlord's free **Konflikt '47 Quick Reference** (7 October 2025, v2).

Game system: `Konflikt_47_2e.gst`. The data files sit at the top level of the repo, following the BSData template. Built from scratch, not from the first-edition BSData files.

## What's in it

- Every unit with Requisition Points per quality (Inexperienced / Regular / Veteran) or its flat cost
- Unit profile: type, composition, base size, standard weapons, movement, Damage Value and Morale per quality
- Hero statistics (Guts, Rift Mastery, Luck) and Rift Unit profiles (Rift dice and named enhancement)
- Options with costs and limits: extra models (priced by the squad's quality), weapon swaps, and add-ons
- Squad and team upgrades, priced per model: they include the base models plus each extra model taken
- Army special rules, and each unit's special rules, by name
- 58 weapon profiles (Range, Shots, Pen, Special Rules) from the Quick Reference charts. They're linked to each
  unit's standard weapons and to the weapon each option adds (e.g. *Replace Rifle with SMG* shows the SMG)

## Not in it yet (needs the rulebook)

- **Close-combat weapons** (Tesla Gauntlet, Combat Blades, claws and so on) and unit-specific weapons not in the
  Quick Reference charts (e.g. Kimura's Energy Projections) are named in the unit profile only. The *Light*
  Schienenkanone uses the Schienenkanone profile; the Panther's special rule covers the difference.
- **Force Selection / Platoons.** The force has no platoon structure; the rulebook (pages 164–171) has the
  rules. Each list's *Special Platoons* (e.g. the US Firefly Platoon) are not modelled either.
- **Generic special rules** (Fast, Heavy, Flight, Tank Hunters…) link to a placeholder that points to the rulebook.
- **Constraints the data doesn't enforce:** "No Mixed Quality" is followed for pricing but not checked, and
  "(only if Engineers option taken)"-style dependencies and per-quality availability are not checked.
- **Rules text.** The published data (`./build.sh --public`) names each rule and points to the army list instead
  of copying Warlord's text, because the PDFs are licensed for personal use only. Run `./build.sh` without
  `--public` to put the full text in a private copy for your own use.

## Checks and releases

Every push and pull request runs `.github/workflows/ci.yml`, which calls `tools/validate.sh`: BattleScribe 2.03 schema
validation, unique ids and resolvable references, and the sample build costs.

The BSData template's GitHub Actions (`check-datafiles`, `publish-catpkg`) are no longer available: the BSData
organisation on GitHub has no public repositories as of November 2026. How New Recruit now picks up community data
is being confirmed with the New Recruit community, so the repo has no release packaging yet.

## Rebuilding

Needs `pdftotext` (poppler) and Python 3. Put the army list PDFs and the Quick Reference PDF in `source/`, then:

```bash
./build.sh --public
```

Pipeline: `pdftotext -layout` → `tools/parse_lists.py` (PDF text → `source/units.json`) →
`tools/parse_weapons.py` (Quick Reference → `source/weapons.json`) → `tools/generate.py` (JSON → `.gst`/`.cat`,
weapon names matched by `tools/weapons.py`) → `tools/validate.sh` (schema, then `tools/check_refs.py` for unique IDs and resolvable references, then
`tools/simulate.py`, which prices sample builds from the XML and compares them with hand-totalled PDF costs).
IDs come from a hash of each unit's and option's name, so they don't change between rebuilds; existing
rosters keep working when the points change.


### Fixes applied to the source

- Japan, Flamethrower Team: the PDF prints the team's weapons under *Unit Type*. The parser sets the type to *Flamethrower Team*.
- Japanese names: the PDF font drops macrons (*Onryō* comes out as "ONRYO-"). The generator fixes these names.
