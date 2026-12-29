"""Draws the app icon: a receipt torn into two shares.

Run it in this folder, then follow README.md.
"""

LEFT, RIGHT, TOP, BOTTOM = 246, 778, 176, 800
TOOTH = 62
TEAR = [(540, TOP), (488, 306), (540, 436), (484, 566), (536, 696), (512, BOTTOM)]

PAPER, INK, TOTAL = '#FFFEFB', '#1B1B1D', '#C81E33'

# Background and the shadow on it.
OAT = ('#E6D3B5', '#C2AA84')
BLACK = ('#1B1B1D', '#000000')

# The printed lines run across the tear, so that the halves read as one bill.
LINES = [(318, 286, 388, 56), (318, 404, 388, 56)]
TOTAL_LINE = (318, 548, 388, 112)

HALVES = [
    ('left', 'rotate(-8 512 512) translate(-32 -22)'),
    ('right', 'rotate(-8 512 512) translate(32 22)'),
]


def teeth(start, end, count):
    step = (end - start) / count
    points = []
    for i in range(count):
        points += [(start + step * (i + .5), BOTTOM + TOOTH),
                   (start + step * (i + 1), BOTTOM)]
    return points


def outline(half):
    if half == 'left':
        points = [(LEFT, TOP)] + TEAR + teeth(512, LEFT, 3)
    else:
        points = ([(540, TOP), (RIGHT, TOP), (RIGHT, BOTTOM)]
                  + teeth(RIGHT, 512, 3)[:-1] + TEAR[:0:-1])
    return 'M' + ' L'.join(f'{x:g} {y:g}' for x, y in points) + ' Z'


def bar(line, color):
    x, y, width, height = line
    return (f'<rect x="{x}" y="{y}" width="{width}" height="{height}" '
            f'rx="{min(height / 2, 28):g}" fill="{color}"/>')


def clips():
    """One clip per half, and one that reaches into the gap of the tear.

    Lines that are cut out use the second one. Otherwise a thin edge of paper
    would show where they meet the gap.
    """
    body = '<defs>'
    for half, _ in HALVES:
        shift = 14 if half == 'left' else -14
        body += (f'<clipPath id="{half}"><path d="{outline(half)}"/></clipPath>'
                 f'<clipPath id="{half}-open"><path d="{outline(half)}" '
                 f'transform="translate({shift} 0)"/></clipPath>')
    return body + '</defs>'


def receipt(shadow):
    body = clips()
    for half, transform in HALVES:
        body += (
            f'<g transform="{transform}">'
            f'<path d="{outline(half)}" fill="{shadow}" transform="translate(0 20)"/>'
            f'<path d="{outline(half)}" fill="{PAPER}"/>'
            f'<g clip-path="url(#{half})">'
            + ''.join(bar(line, INK) for line in LINES)
            + bar(TOTAL_LINE, TOTAL) + '</g></g>')
    return body


def silhouette():
    """One color with the lines cut out, for themed icons on Android 13+."""
    body = clips() + '<mask id="lines">'
    for half, transform in HALVES:
        body += (f'<g transform="{transform}"><path d="{outline(half)}" fill="#fff"/>'
                 f'<g clip-path="url(#{half}-open)">'
                 + ''.join(bar(line, '#000') for line in [*LINES, TOTAL_LINE])
                 + '</g></g>')
    return body + '</mask><rect width="1024" height="1024" fill="#fff" mask="url(#lines)"/>'


def svg(body, background=None):
    fill = f'<rect width="1024" height="1024" fill="{background}"/>' if background else ''
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024">'
            f'{fill}{body}</svg>\n')


if __name__ == '__main__':
    for name, content in {
        'icon': svg(receipt(OAT[1]), OAT[0]),
        'icon_dark': svg(receipt(BLACK[1]), BLACK[0]),
        'foreground': svg(receipt(OAT[1])),
        'monochrome': svg(silhouette()),
    }.items():
        with open(f'{name}.svg', 'w') as file:
            file.write(content)
