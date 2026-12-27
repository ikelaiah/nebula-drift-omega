"""Check palette contrast against the main editor background."""
import re
from pathlib import Path


def luminance(color):
    channels = [int(color[i:i+2], 16) / 255 for i in (0, 2, 4)]
    linear = [c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
              for c in channels]
    return sum(c * w for c, w in zip(linear, (0.2126, 0.7152, 0.0722)))


source = Path('colors/nebula-drift-omega.vim').read_text()
block = source.split('if s:light\n', 1)[1].split('\nendif', 1)[0]
light, dark = block.split('\nelse\n')
for style, palette in [('light', light), ('dark', dark)]:
    colors = dict(re.findall(r'let s:(\w+)\s*= "#([0-9a-f]{6})"', palette))
    background = luminance(colors['bg0'])
    for name, color in colors.items():
        if name.startswith('bg') or name == 'selection':
            continue
        low, high = sorted((background, luminance(color)))
        ratio = (high + 0.05) / (low + 0.05)
        print(f'{style} {name} {ratio:.2f}')
        assert ratio >= (3 if name == 'fg3' else 4.5), (style, name, ratio)

    # Check the actual group definitions, including secondary backgrounds.
    for group in ['Folded', 'TabLine', 'StatusLineNC', 'Pmenu', 'PmenuSel',
                  'NormalFloat', 'Visual', 'VisualNOS']:
        match = re.search(r'hi\("' + group + r'",\s*([^,]+),\s*s:(\w+),', source)
        fg, bg = match.groups()
        ink = colors[fg[2:]] if fg.startswith('s:') else fg.strip('"#')
        low, high = sorted([luminance(ink), luminance(colors[bg])])
        assert (high + .05) / (low + .05) >= 4.5, (style, group)
        if group.startswith('Visual'):
            low, high = sorted([background, luminance(colors[bg])])
            assert (high + .05) / (low + .05) >= 3, (style, group, 'selection')
