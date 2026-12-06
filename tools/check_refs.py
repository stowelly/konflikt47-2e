"""Check that ids are unique and every targetId/childId/typeId/scope reference resolves."""
import glob, sys, xml.etree.ElementTree as ET
from collections import Counter
d = sys.argv[1] if len(sys.argv) > 1 else 'data'
gst = ET.parse(glob.glob(f'{d}/*.gst')[0]).getroot()
gst_ids = {e.get('id') for e in gst.iter() if e.get('id')}
ok = True
for cat in sorted(glob.glob(f'{d}/*.cat')):
    root = ET.parse(cat).getroot()
    ids = Counter(e.get('id') for e in root.iter() if e.get('id'))
    dup = [i for i, n in ids.items() if n > 1]
    known = set(ids) | gst_ids | {'parent', 'self', 'force', 'roster', 'primary-category', 'ancestor'}
    bad = [(e.tag.split('}')[1], a, e.get(a)) for e in root.iter() for a in ('targetId', 'childId', 'typeId', 'scope',
           'defaultSelectionEntryId', 'publicationId') if e.get(a) and e.get(a) not in known]
    ok &= not dup and not bad
    print(cat, 'ids', len(ids), 'dups', dup[:3], 'bad refs', bad[:3])
gdup = [i for i, n in Counter(e.get('id') for e in gst.iter() if e.get('id')).items() if n > 1]
print('gst dups', gdup)
sys.exit(0 if ok and not gdup else 1)
