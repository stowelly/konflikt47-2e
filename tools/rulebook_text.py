"""Read the Konflikt '47 rulebook PDF as headed sections, in reading order.

The rulebook is set in two columns, which `pdftotext -layout` interleaves, so this uses
PyMuPDF to read text spans with their fonts and positions:

- each page's lines are read left column first, then right, top to bottom;
- section titles are RustCore at 18pt; rule names RustCore at 14-14.5pt; sub-headings Veneer at 13pt;
- body text is the Garamond face; running heads (Veneer), captions (small RustCore),
  quotations and page numbers are dropped.

`sections(pdf, first, last)` returns [{'title', 'page', 'level', 'text'}] where page is the
printed page number (PDF page - 1).

Usage: python3 tools/rulebook_text.py RULEBOOK.pdf FIRST_PRINTED_PAGE LAST_PRINTED_PAGE
"""
import re
import sys

import pymupdf

BODY_FONTS = ('Garamond',)
HEAD_FONT = 'RustCore'
SUBHEAD_FONT = 'Veneer'
PAGE_OFFSET = 1  # PDF page index (1-based) = printed page + 1


def _lines(page):
    width = page.rect.width
    out = []
    for b in page.get_text('dict')['blocks']:
        for ln in b.get('lines', []):
            spans = [s for s in ln['spans'] if s['text'].strip()]
            if not spans:
                continue
            x0, y0 = ln['bbox'][0], ln['bbox'][1]
            col = 0 if x0 < width / 2 - 15 else 1
            out.append((col, round(y0, 1), x0, spans))
    out.sort(key=lambda t: (t[0], t[1], t[2]))
    return out


def _kind(spans):
    s = max(spans, key=lambda s: len(s['text']))
    font, size = s['font'], s['size']
    if font.startswith(HEAD_FONT) and size >= 17:
        return 'h2'                      # section titles (RustCore Stamp, 18pt)
    if font.startswith(HEAD_FONT) and size >= 12:
        return 'h3'                      # rule names and chart titles (RustCore, 14-14.5pt)
    if font.startswith(SUBHEAD_FONT) and 12.5 <= size < 13.5:
        return 'h3'                      # sub-headings (Veneer, 13pt); 14pt Veneer is the running head
    if font.startswith(BODY_FONTS) and 9.5 <= size <= 12:
        return 'body'
    return None


def _join(spans):
    return ''.join(s['text'] for s in spans)


def sections(pdf, first, last):
    doc = pymupdf.open(pdf)
    secs = []
    cur = None
    for printed in range(first, last + 1):
        page = doc[printed + PAGE_OFFSET - 1]
        for col, y, x, spans in _lines(page):
            kind = _kind(spans)
            text = _join(spans).strip()
            if kind in ('h2', 'h3'):
                if cur and cur['text'] == '' and cur['title'] and kind == 'h3' and cur['level'] == kind \
                        and y - cur['_y'] < 20 and col == cur['_col']:
                    cur['title'] += ' ' + text  # a heading broken over two lines
                    cur['_y'] = y
                    continue
                cur = {'title': text, 'page': printed, 'level': kind, 'text': '', '_y': y, '_col': col}
                secs.append(cur)
            elif kind == 'body' and cur is not None:
                gap = y - cur['_y'] if col == cur['_col'] else 0
                if cur['text'] and (gap > 16):
                    cur['text'] += '\n\n'
                elif cur['text']:
                    cur['text'] += '\n' if text.startswith('•') else ' '
                cur['text'] += text
                cur['_y'], cur['_col'] = y, col
    for s in secs:
        t = re.sub(r'(\w)- (\w)', r'\1-\2', s['text'])     # a line ending in a hyphen joins without a space
        t = re.sub(r'[ \t]+', ' ', t)
        s['text'] = t.strip()
        del s['_y'], s['_col']
    return secs


if __name__ == '__main__':
    for s in sections(sys.argv[1], int(sys.argv[2]), int(sys.argv[3])):
        print(f"[{s['level']} p{s['page']}] {s['title']}\n{s['text']}\n")
