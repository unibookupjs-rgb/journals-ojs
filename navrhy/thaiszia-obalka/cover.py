import math, random, cairosvg, io
from PIL import Image, ImageDraw, ImageFont, ImageFilter
from fontTools.ttLib import TTFont
F='/home/claude/fontprev/'
W,H=1400,2000
GREEN='#3b5345'; DARK='#2d4034'; ORANGE='#e39b5f'; PAPER='#fbfaf5'; INK='#1f2b26'; SAGE='#8a9a7e'
cm={}
def cmap(p):
    if p not in cm: cm[p]=set(TTFont(p).getBestCmap())
    return cm[p]
def text(d,xy,t,fam,w,st,size,fill,anchor='ls',spacing=0,center=False,right=False):
    a=F+f'c-{fam}-latin-{w}-{st}.ttf'; b=F+f'c-{fam}-latin-ext-{w}-{st}.ttf'
    fa=ImageFont.truetype(a,size); fb=ImageFont.truetype(b,size); ca=cmap(a)
    widths=[(ch,(fa if ord(ch) in ca else fb)) for ch in t]
    tw=sum(d.textlength(ch,font=f) for ch,f in widths)+spacing*(len(t)-1)
    x,y=xy
    if center: x-=tw/2
    if right: x-=tw
    for ch,f in widths:
        d.text((x,y),ch,font=f,fill=fill,anchor='ls'); x+=d.textlength(ch,font=f)+spacing
    return tw
def svg_png(svg,w,h):
    return Image.open(io.BytesIO(cairosvg.svg2png(bytestring=svg.encode(),output_width=w,output_height=h))).convert('RGBA')

# ---- botanical illustration: fern frond + flowering herb (line art) ----
def frond_paths(x,y,L,ang,lw,col,bend=0.12):
    p=[]; pts=[]; n=26
    for i in range(n+1):
        t=i/n; a=ang+bend*t
        pts.append((x+math.cos(a)*L*t, y-math.sin(a)*L*t))
    p.append(f'<path d="M'+' L'.join(f'{a:.1f},{b:.1f}' for a,b in pts)+f'" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    for i in range(2,n):
        t=i/n; px,py=pts[i]; nx,ny=pts[i+1]; da=math.atan2(-(ny-py),nx-px)
        ll=L*0.30*math.sin(math.pi*(t*0.9+0.08))*(1-t*0.35)
        for s in (1,-1):
            a=da+s*math.radians(58)
            # pinna with small lobes
            ex,ey=px+math.cos(a)*ll, py-math.sin(a)*ll
            c1x,c1y=px+math.cos(a+s*0.25)*ll*0.5, py-math.sin(a+s*0.25)*ll*0.5
            c2x,c2y=px+math.cos(a-s*0.18)*ll*0.5, py-math.sin(a-s*0.18)*ll*0.5
            p.append(f'<path d="M{px:.1f},{py:.1f} Q{c1x:.1f},{c1y:.1f} {ex:.1f},{ey:.1f} Q{c2x:.1f},{c2y:.1f} {px:.1f},{py:.1f}" stroke="{col}" stroke-width="{lw*0.55:.2f}" fill="none"/>')
    return p
def herb_paths(x,y,L,col,lw):
    p=[]
    pts=[(x+math.sin(t*2.2)*14, y-L*t) for t in [i/30 for i in range(31)]]
    p.append(f'<path d="M'+' L'.join(f'{a:.1f},{b:.1f}' for a,b in pts)+f'" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    for i,t in enumerate([0.18,0.32,0.46,0.6,0.72]):
        px,py=pts[int(t*30)]; s=1 if i%2 else -1; ll=L*(0.22-0.025*i)
        a=math.radians(90+s*55)
        tx,ty=px+math.cos(a)*ll, py-math.sin(a)*ll*0.55-ll*0.25
        n1x,n1y=px+math.cos(a+0.5)*ll*0.55, py-math.sin(a+0.5)*ll*0.55-ll*0.2
        n2x,n2y=px+math.cos(a-0.5)*ll*0.55, py-math.sin(a-0.5)*ll*0.55
        p.append(f'<path d="M{px:.1f},{py:.1f} Q{n1x:.1f},{n1y:.1f} {tx:.1f},{ty:.1f} Q{n2x:.1f},{n2y:.1f} {px:.1f},{py:.1f} Z M{px:.1f},{py:.1f} L{tx:.1f},{ty:.1f}" stroke="{col}" stroke-width="{lw*0.6:.2f}" fill="none"/>')
    fx,fy=pts[-1]
    for k in range(6):
        a=math.radians(90+k*60); r=L*0.06
        p.append(f'<ellipse cx="{fx+math.cos(a)*r*1.3:.1f}" cy="{fy-math.sin(a)*r*1.3:.1f}" rx="{r*0.75:.1f}" ry="{r*0.45:.1f}" transform="rotate({-math.degrees(a):.1f} {fx+math.cos(a)*r*1.3:.1f} {fy-math.sin(a)*r*1.3:.1f})" stroke="{col}" stroke-width="{lw*0.6:.2f}" fill="none"/>')
    p.append(f'<circle cx="{fx:.1f}" cy="{fy:.1f}" r="{L*0.025:.1f}" stroke="{col}" stroke-width="{lw*0.6:.2f}" fill="none"/>')
    return p

def specimen(w,h,col,lw=3.2):
    els=frond_paths(w*0.46,h*0.98,h*0.92,math.radians(86),lw,col)
    els+=herb_paths(w*0.70,h*0.98,h*0.62,col,lw*0.9)
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'+''.join(els)+'</svg>'
    return svg_png(svg,w,h)

def pattern(w,h,base,line,alpha):
    hdr=Image.open('/home/claude/journals-ojs/casopisy/thaiszia/thaisziaTheme/images/header-map.jpg').convert('L')
    tile=hdr.resize((int(hdr.width*w/hdr.width*1.0), int(hdr.height*w/hdr.width)))
    img=Image.new('RGB',(w,h),base)
    y=0
    while y<h:
        img.paste(Image.composite(Image.new('RGB',tile.size,line),Image.new('RGB',tile.size,base),tile.point(lambda v:int(max(0,v-170)*alpha))),(0,y)); y+=tile.height
    return img

round_logo=Image.open('/home/claude/journals-ojs/casopisy/thaiszia/thaisziaTheme/images/logo-bz-round-en.png').convert('RGBA')
upjs=Image.open('/home/claude/journals-ojs/casopisy/thaiszia/thaisziaTheme/images/logo-upjs-en.png').convert('RGBA')

def tape(d,x,y,w,h,ang):
    t=Image.new('RGBA',(w,h),(227,155,95,150)); return t.rotate(ang,expand=True)

# ================= VARIANT A: green cover, herbarium sheet =================
def variant_a():
    img=pattern(W,H,GREEN,'#5d7566',0.55); d=ImageDraw.Draw(img)
    d.rectangle([0,0,W,14],fill=ORANGE)
    text(d,(W/2,150),'P. J. ŠAFÁRIK UNIVERSITY IN KOŠICE  ·  BOTANICAL GARDEN','source-sans-3','600','normal',30,'#d4dccb',center=True,spacing=4)
    text(d,(W/2,370),'Thaiszia','alegreya','600','normal',230,'#ffffff',center=True)
    text(d,(W/2,465),'Journal of Botany','alegreya','400','italic',86,'#e9c9a8',center=True)
    # sheet
    sx,sy,sw,sh=300,600,800,1060
    sh_img=Image.new('RGBA',(sw+60,sh+60),(0,0,0,0)); sd=ImageDraw.Draw(sh_img)
    sd.rectangle([30,40,30+sw,40+sh],fill=(0,0,0,110)); sh_img=sh_img.filter(ImageFilter.GaussianBlur(18))
    sheet=Image.new('RGBA',(sw,sh),PAPER); pd=ImageDraw.Draw(sheet)
    pd.rectangle([0,0,sw-1,sh-1],outline='#e3dfd2',width=2)
    pl=specimen(560,760,SAGE,3.6); sheet.alpha_composite(pl,(110,40))
    # label
    pd.rectangle([sw-430,sh-250,sw-40,sh-40],fill='#ffffff',outline='#d8d3c4',width=2)
    lg=round_logo.resize((170,170)); sheet.alpha_composite(lg,(sw-420,sh-240))
    text(pd,(sw-240,sh-180),'HERBARIUM','source-sans-3','600','normal',22,'#6b706a',spacing=3)
    text(pd,(sw-240,sh-140),'Vol. 36','alegreya','600','normal',40,INK)
    text(pd,(sw-240,sh-98),'No. 2 · 2026','alegreya','400','normal',34,INK)
    sheet=sheet.rotate(-1.6,expand=True,resample=Image.BICUBIC)
    img.paste(sh_img,(sx-30,sy-30),sh_img); img.paste(sheet,(sx,sy),sheet)
    for (tx,ty,ang) in [(sx+90,sy-18,-6),(sx+sw-230,sy-10,5)]:
        t=Image.new('RGBA',(150,48),(227,155,95,170)).rotate(ang,expand=True); img.paste(t,(tx,ty),t)
    d=ImageDraw.Draw(img)
    text(d,(W/2,1820),'ISSN 1210-0420 (print)   ·   ISSN 2644-5441 (online)','source-sans-3','400','normal',30,'#d4dccb',center=True,spacing=1)
    text(d,(W/2,1880),'journals.upjs.sk/thaiszia','source-sans-3','600','normal',30,ORANGE,center=True,spacing=1)
    return img

# ================= VARIANT B: paper cover = herbarium sheet, green band =================
def variant_b():
    img=Image.new('RGB',(W,H),PAPER); d=ImageDraw.Draw(img)
    # green band top
    band=pattern(W,620,GREEN,'#5d7566',0.5); img.paste(band,(0,0))
    d.rectangle([0,620,W,634],fill=ORANGE)
    text(d,(110,170),'P. J. ŠAFÁRIK UNIVERSITY IN KOŠICE · BOTANICAL GARDEN','source-sans-3','600','normal',28,'#d4dccb',spacing=3)
    text(d,(102,410),'Thaiszia','alegreya','600','normal',250,'#ffffff')
    text(d,(110,520),'Journal of Botany','alegreya','400','italic',88,'#e9c9a8')
    # big plant on paper
    pl=specimen(900,1180,'#6f8466',4.2); img.paste(pl,(140,700),pl)
    for (tx,ty,ang) in [(470,1530,-8),(860,1380,6)]:
        t=Image.new('RGBA',(130,40),(227,155,95,160)).rotate(ang,expand=True); img.paste(t,(tx,ty),t)
    d=ImageDraw.Draw(img)
    # herbarium label bottom right
    lx,ly,lw_,lh=820,1560,480,330
    d.rectangle([lx,ly,lx+lw_,ly+lh],fill='#ffffff',outline='#cfc9b8',width=2)
    d.line([lx+20,ly+70,lx+lw_-20,ly+70],fill='#e3dfd2',width=2)
    text(d,(lx+24,ly+52),'THAISZIA · HERBARIUM','source-sans-3','600','normal',24,'#6b706a',spacing=3)
    text(d,(lx+24,ly+140),'Volume 36','alegreya','600','normal',52,INK)
    text(d,(lx+24,ly+200),'Number 2 · 2026','alegreya','400','normal',42,INK)
    text(d,(lx+24,ly+262),'ISSN 1210-0420 · eISSN 2644-5441','source-sans-3','400','normal',24,'#6b706a')
    text(d,(lx+24,ly+302),'journals.upjs.sk/thaiszia','source-sans-3','600','normal',24,'#c77a3c')
    lg=round_logo.resize((210,210)); img.paste(lg,(130,1700),lg)
    return img

# ================= VARIANT C: green split, specimen strip =================
def variant_c():
    img=pattern(W,H,DARK,'#4a6152',0.6); d=ImageDraw.Draw(img)
    # left vertical title
    text(d,(110,200),'BOTANICAL GARDEN','source-sans-3','600','normal',30,ORANGE,spacing=5)
    text(d,(110,245),'P. J. ŠAFÁRIK UNIVERSITY IN KOŠICE','source-sans-3','400','normal',28,'#d4dccb',spacing=3)
    text(d,(96,520),'Thai','alegreya','600','normal',260,'#ffffff')
    text(d,(96,760),'szia','alegreya','600','normal',260,'#ffffff')
    text(d,(110,860),'Journal of Botany','alegreya','400','italic',80,'#e9c9a8')
    d.rectangle([110,910,330,918],fill=ORANGE)
    text(d,(110,1010),'Vol. 36 · No. 2','alegreya','600','normal',56,'#ffffff')
    text(d,(110,1080),'2026','alegreya','400','normal',56,'#ffffff')
    # tall sheet on right
    sheet=Image.new('RGBA',(560,1480),PAPER); pd=ImageDraw.Draw(sheet)
    pl=specimen(480,1200,SAGE,3.4); sheet.alpha_composite(pl,(30,40))
    lg=round_logo.resize((150,150)); sheet.alpha_composite(lg,(380,1300))
    sheet=sheet.rotate(2.2,expand=True,resample=Image.BICUBIC)
    shadow=Image.new('RGBA',(sheet.width+80,sheet.height+80),(0,0,0,0)); ImageDraw.Draw(shadow).rectangle([40,50,sheet.width+30,sheet.height+40],fill=(0,0,0,120)); shadow=shadow.filter(ImageFilter.GaussianBlur(22))
    img.paste(shadow,(730,210),shadow); img.paste(sheet,(770,240),sheet)
    for (tx,ty,ang) in [(840,225,-5),(1150,250,7)]:
        t=Image.new('RGBA',(140,44),(227,155,95,170)).rotate(ang,expand=True); img.paste(t,(tx,ty),t)
    d=ImageDraw.Draw(img)
    text(d,(110,1880),'ISSN 1210-0420 (print) · ISSN 2644-5441 (online)','source-sans-3','400','normal',28,'#d4dccb',spacing=1)
    return img

outs=[]
for name,fn in [('A',variant_a),('B',variant_b),('C',variant_c)]:
    im=fn(); im.convert('RGB').save(f'/home/claude/nahlady/Thaiszia-obalka-navrh-{name}.jpg',quality=90); outs.append(im)
# overview sheet
ov=Image.new('RGB',(3*480+4*40,700+110),'#ffffff'); od=ImageDraw.Draw(ov)
for i,im in enumerate(outs):
    t=im.convert('RGB').resize((480,686)); ov.paste(t,(40+i*520,80))
    text(od,(40+i*520,58),f'Návrh {"ABC"[i]}','source-sans-3','600','normal',30,INK)
ov.save('/home/claude/nahlady/Thaiszia-obalka-navrhy.jpg',quality=88)
print('ok')
