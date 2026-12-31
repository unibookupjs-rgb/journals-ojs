import math
import numpy as np
from PIL import Image, ImageDraw, ImageFont
from fontTools.ttLib import TTFont

S = 4                      # supersampling
SRC = '/home/claude/obalka/in/upjs-round.jpg'
FA = '/home/claude/fontprev/c-josefin-latin-600.ttf'
FB = '/home/claude/fontprev/c-josefin-latin-ext-600.ttf'
TEXT = 'PAVOL JOZEF ŠAFÁRIK UNIVERSITY IN KOŠICE'

g = np.asarray(Image.open(SRC).convert('L')).astype(float)
N = g.shape[0]
mask = np.clip((255 - g) / 255 * 1.9, 0, 1)
big = np.asarray(Image.fromarray((mask * 255).astype('uint8')).resize((N * S, N * S), Image.LANCZOS)).astype(float) / 255
c = N * S / 2
yy, xx = np.indices(big.shape)
d = np.hypot(xx - c, yy - c) / S
ang = (np.degrees(np.arctan2(xx - c, -(yy - c))) + 360) % 360   # 0 = top, clockwise
# erase old Slovak text band, keep the "• 1959 •" at the bottom
band = (d > 196) & (d < 256) & ~((ang > 162) & (ang < 198) & (d < 250))
big[band] = 0
out = Image.fromarray((big * 255).astype('uint8'))

# arc text
cmapA = set(TTFont(FA).getBestCmap())
size = 41 * S
fa, fb = ImageFont.truetype(FA, size), ImageFont.truetype(FB, size)
fnt = lambda ch: fa if ord(ch) in cmapA else fb
Rb = 204 * S                                   # baseline radius
widths = [fnt(ch).getlength(ch) for ch in TEXT]
span = math.radians(284)                       # arc used by the text
track = (span * Rb - sum(widths)) / (len(TEXT) - 1)
theta = -span / 2
asc = fa.getmetrics()[0]
for ch, w in zip(TEXT, widths):
    mid = theta + (w / 2) / Rb
    if ch != ' ':
        gl = Image.new('L', (int(w) + 40 * S, asc + 20 * S), 0)
        ImageDraw.Draw(gl).text((20 * S, asc + 4 * S), ch, font=fnt(ch), fill=255, anchor='ls')
        gl = gl.rotate(-math.degrees(mid), resample=Image.BICUBIC, expand=True)
        # glyph box centre: baseline is 16*S above the box bottom before rotation
        hb = (asc + 20 * S) / 2 - (asc + 4 * S)          # baseline offset from box centre (negative = above)
        r = Rb - hb
        px = c + r * math.sin(mid); py = c - r * math.cos(mid)
        out.paste(255, (int(px - gl.width / 2), int(py - gl.height / 2)), gl)
    theta += (w + track) / Rb

out = out.resize((N * 2, N * 2), Image.LANCZOS)
out.save('/home/claude/obalka/in/upjs-round-en-mask.png')
col = Image.new('RGBA', out.size, (205, 133, 60, 255)); col.putalpha(out)
col.save('/home/claude/nahlady/UPJS-logo-okruhle-EN.png')
bg = Image.new('RGB', out.size, 'white'); bg.paste(col, (0, 0), col); bg.save('/tmp/seal.jpg', quality=90)
print('ok')
