import math, random, cairosvg
from PIL import Image, ImageDraw, ImageFont
random.seed(7)
OUT='/home/claude/build2/thaisziaTheme/images/'

def frond(x, y, L, ang, lw, col, leaves=True):
    """pinnate frond / sprig as svg paths: stem curve + paired leaflets"""
    p=[]
    bend=random.uniform(-0.25,0.25)
    pts=[]
    n=18
    for i in range(n+1):
        t=i/n
        a=ang+bend*t
        pts.append((x+math.cos(a)*L*t + math.sin(t*math.pi)*bend*L*0.25, y-math.sin(a)*L*t))
    d='M'+' L'.join(f'{px:.1f},{py:.1f}' for px,py in pts)
    p.append(f'<path d="{d}" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    if leaves:
        for i in range(2,n):
            t=i/n; px,py=pts[i]
            nx,ny=pts[i+1]; da=math.atan2(-(ny-py),nx-px)
            ll=L*0.22*(1-t)**0.8+L*0.03
            for s in (1,-1):
                a=da+s*math.radians(52)
                ex,ey=px+math.cos(a)*ll, py-math.sin(a)*ll
                cx,cy=px+math.cos(a+s*0.35)*ll*0.55, py-math.sin(a+s*0.35)*ll*0.55
                p.append(f'<path d="M{px:.1f},{py:.1f} Q{cx:.1f},{cy:.1f} {ex:.1f},{ey:.1f}" stroke="{col}" stroke-width="{lw*0.8:.2f}" fill="none" stroke-linecap="round"/>')
    return p

def leafy(x,y,L,ang,lw,col):
    p=[]
    ex,ey=x+math.cos(ang)*L, y-math.sin(ang)*L
    cx,cy=x+math.cos(ang+0.3)*L*0.5, y-math.sin(ang+0.3)*L*0.5
    p.append(f'<path d="M{x:.1f},{y:.1f} Q{cx:.1f},{cy:.1f} {ex:.1f},{ey:.1f}" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    for i in range(1,7):
        t=i/7; px=x+(ex-x)*t; py=y+(ey-y)*t
        s=1 if i%2 else -1; a=ang+s*0.9; ll=L*0.28*(1-t*0.5)
        tx,ty=px+math.cos(a)*ll, py-math.sin(a)*ll
        # leaf outline (two curves)
        n1x,n1y=px+math.cos(a+0.35)*ll*0.6, py-math.sin(a+0.35)*ll*0.6
        n2x,n2y=px+math.cos(a-0.35)*ll*0.6, py-math.sin(a-0.35)*ll*0.6
        p.append(f'<path d="M{px:.1f},{py:.1f} Q{n1x:.1f},{n1y:.1f} {tx:.1f},{ty:.1f} Q{n2x:.1f},{n2y:.1f} {px:.1f},{py:.1f} Z M{px:.1f},{py:.1f} L{tx:.1f},{ty:.1f}" stroke="{col}" stroke-width="{lw*0.7:.2f}" fill="none"/>')
    return p

# ---- header pattern (grey + white lines, like the GC map) 2576x538 ----
W,H=2576,538
els=[f'<rect width="{W}" height="{H}" fill="#a9aba6"/>']
x=-40
while x<W+60:
    kind=random.random()
    yb=H+random.uniform(10,60)
    L=random.uniform(260,520); ang=math.radians(random.uniform(62,118)); lw=random.uniform(2.2,3.6)
    if kind<0.55: els+=frond(x,yb,L,ang,lw,'#ffffff')
    else: els+=leafy(x,yb,L,ang,lw,'#ffffff')
    # smaller ones from top
    if random.random()<0.6:
        els+=frond(x+random.uniform(30,90),random.uniform(-30,30)+0,random.uniform(150,260),math.radians(random.uniform(-110,-70)),lw*0.8,'#f1f2ef')
    x+=random.uniform(90,170)
svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">'+''.join(els)+'</svg>'
cairosvg.svg2png(bytestring=svg.encode(),write_to='/tmp/hdr.png')
Image.open('/tmp/hdr.png').convert('RGB').save(OUT+'header-map.jpg',quality=82,optimize=True)

# ---- footer silhouette 588x344 (grey filled plants on transparent) ----
W,H=588,344; col='#b4b8b0'
els=[]
def filled_leaf(px,py,a,ll,w):
    tx,ty=px+math.cos(a)*ll, py-math.sin(a)*ll
    n1x,n1y=px+math.cos(a+w)*ll*0.55, py-math.sin(a+w)*ll*0.55
    n2x,n2y=px+math.cos(a-w)*ll*0.55, py-math.sin(a-w)*ll*0.55
    return f'<path d="M{px:.1f},{py:.1f} Q{n1x:.1f},{n1y:.1f} {tx:.1f},{ty:.1f} Q{n2x:.1f},{n2y:.1f} {px:.1f},{py:.1f} Z" fill="{col}"/>'
def plant(x,L,ang,lw,lf,w=0.45,nleaf=12):
    out=[]; pts=[]
    for i in range(21):
        t=i/20; a=ang-0.15*t
        pts.append((x+math.cos(a)*L*t, H-math.sin(a)*L*t))
    out.append('<path d="M'+' L'.join(f'{a:.1f},{b:.1f}' for a,b in pts)+f'" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    for i in range(3,20):
        t=i/20; px,py=pts[i]
        da=math.atan2(-(pts[i+1][1]-py),pts[i+1][0]-px)
        ll=lf*(1-t)**0.7+lf*0.15
        for s in (1,-1): out.append(filled_leaf(px,py,da+s*math.radians(50),ll,w))
    out.append(filled_leaf(*pts[-1],math.atan2(-(pts[-1][1]-pts[-2][1]),pts[-1][0]-pts[-2][0]),lf*0.5,w))
    return out
els+=plant(330,330,math.radians(93),5,58,0.42)
els+=plant(220,250,math.radians(110),4,44,0.5)
els+=plant(450,230,math.radians(72),4,40,0.5)
els+=plant(120,160,math.radians(120),3,30,0.55)
els+=plant(540,150,math.radians(62),3,28,0.55)
# grass blades
for gx in range(60,588,26):
    h=random.uniform(30,80); bend=random.uniform(-25,25)
    els.append(f'<path d="M{gx-4},{H} Q{gx+bend/2},{H-h*0.6} {gx+bend},{H-h} Q{gx+bend/2+2},{H-h*0.55} {gx+4},{H} Z" fill="{col}"/>')
svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">'+''.join(els)+'</svg>'
cairosvg.svg2png(bytestring=svg.encode(),write_to=OUT+'silhouette.png')

# ---- logo 542x180 ----
im=Image.new('RGBA',(542,180),(0,0,0,0)); d=ImageDraw.Draw(im)
fT=ImageFont.truetype('crimson-text-600.ttf',150)
fN=ImageFont.truetype('crimson-text-600.ttf',62)
fS=ImageFont.truetype('crimson-text-400-italic.ttf',44)
d.text((12,92),'T',font=fT,fill='#c97d40',anchor='lm')
d.line([(112,22),(112,158)],fill='#8f958c',width=4)
def spaced(x,y,txt,font,fill,sp):
    for ch in txt:
        d.text((x,y),ch,font=font,fill=fill,anchor='ls'); x+=d.textlength(ch,font=font)+sp
    return x
spaced(140,86,'THAISZIA',fN,'#24362c',7)
d.text((142,142),'Journal of Botany',font=fS,fill='#4c6152',anchor='ls')
im.save(OUT+'gc-logo.png',optimize=True)
print('done')
