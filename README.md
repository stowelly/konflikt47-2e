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

Game system: `data/Konflikt_47_2e.gst`. Built from scratch, not from the first-edition BSData files.

## What's in it

- Every unit with Requisition Points per quality (Inexperienced / Regular / Veteran) or its flat cost
- Unit profile: type, composition, base size, standard weapons, movement, Damage Value and Morale per quality
- Hero statistics (Guts, Rift Mastery, Luck) and Rift Unit profiles (Rift dice and named enhancement)
- Options with costs and limits: extra models (priced by the squad's quality), weapon swaps, and add-ons
- Squad and team upgrades, priced per model: they include the base models plus each extra model taken
- Army special rules, and each unit's special rules, by name

## Not in it yet (needs the rulebook)

- **Weapon statistics.** Range, Shots, Pen and weapon rules are not in the free lists. A `Weapon` profile type
  exists in the `.gst` file and is empty.
- **Force Selection / Platoons.** The force has no platoon structure; the rulebook (pages 164–171) has the
  rules. Each list's *Special Platoons* (e.g. the US Firefly Platoon) are not modelled either.
- **Generic special rules** (Fast, Heavy, Flight, Tank Hunters…) link to a placeholder that points to the rulebook.
- **Constraints the data doesn't enforce:** "No Mixed Quality" is followed for pricing but not checked, and
  "(only if Engineers option taken)"-style dependencies and per-quality availability are not checked.
- **Rules text.** The published data (`./build.sh --public`) names each rule and points to the army list instead
  of copying Warlord's text, because the PDFs are licensed for personal use only. Run `./build.sh` without
  `--public` to put the full text in a private copy for your own use.

## Rebuilding

Needs `pdftotext` (poppler) and Python 3. Put the army list PDFs in `source/`, then:

```bash
./build.sh --public
```

Pipeline: `pdftotext -layout` → `tools/parse_lists.py` (PDF text → `source/units.json`) →
`tools/generate.py` (JSON → `.gst`/`.cat`) → `tools/check_refs.py` (IDs unique, references resolve) →
`tools/simulate.py` (prices sample builds from the XML and compares them with hand-totalled PDF costs).
IDs come from a hash of each unit's and option's name, so they don't change between rebuilds; existing
rosters keep working when the points change.

The files also validate against the BattleScribe 2.03 XSD (`Catalogue.xsd` from WarHub/wham).

### Fixes applied to the source

- Japan, Flamethrower Team: the PDF prints the team's weapons under *Unit Type*. The parser sets the type to *Flamethrower Team*.
- Japanese names: the PDF font drops macrons (*Onryō* comes out as "ONRYO-"). The generator fixes these names.
