import math, random
exec(open('cover.py').read().split('# ================= VARIANT A')[0])
random.seed(5)
def P(pts): return 'M'+' L'.join(f'{a:.1f},{b:.1f}' for a,b in pts)
def curve(x0,y0,L,ang,bend,n=40):
    pts=[]
    for i in range(n+1):
        t=i/n; a=ang+bend*t
        # integrate direction
        if i==0: pts.append((x0,y0)); continue
        px,py=pts[-1]; step=L/n
        pts.append((px+math.cos(a)*step, py-math.sin(a)*step))
    return pts
def fern(x0,y0,L,ang,col,lw):
    els=[]; pts=curve(x0,y0,L,ang,-1.1,60)
    els.append(f'<path d="{P(pts)}" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    for i in range(6,59,3):
        t=i/60; px,py=pts[i]; nx,ny=pts[i+1]; da=math.atan2(-(ny-py),nx-px)
        pl=L*0.13*math.sin(math.pi*min(1,(t-0.08)/0.92))**0.9
        for s in (1,-1):
            a=da+s*math.radians(62)
            ppts=curve(px,py,pl,a,-s*0.25,14)
            els.append(f'<path d="{P(ppts)}" stroke="{col}" stroke-width="{lw*0.55:.2f}" fill="none" stroke-linecap="round"/>')
            # pinnules: small rounded lobes along the pinna
            for j in range(1,13,2):
                qx,qy=ppts[j]; rx,ry=ppts[j+1]; db=math.atan2(-(ry-qy),rx-qx)
                ll=pl*0.16*(1-j/14)
                for u in (1,-1):
                    b=db+u*math.radians(55)
                    ex,ey=qx+math.cos(b)*ll, qy-math.sin(b)*ll
                    cx,cy=qx+math.cos(b+u*0.6)*ll*0.7, qy-math.sin(b+u*0.6)*ll*0.7
                    els.append(f'<path d="M{qx:.1f},{qy:.1f} Q{cx:.1f},{cy:.1f} {ex:.1f},{ey:.1f}" stroke="{col}" stroke-width="{lw*0.38:.2f}" fill="none" stroke-linecap="round"/>')
    return els
def umbel(x0,y0,L,col,lw):
    els=[]; pts=curve(x0,y0,L,math.radians(90),0.0,50)
    els.append(f'<path d="{P(pts)}" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    tx,ty=pts[-1]
    R=L*0.24
    for k in range(11):
        a=math.radians(30+k*12)
        ex,ey=tx+math.cos(a)*R, ty-math.sin(a)*R*0.75
        cx,cy=tx+math.cos(a)*R*0.5, ty-math.sin(a)*R*0.25
        els.append(f'<path d="M{tx:.1f},{ty:.1f} Q{cx:.1f},{cy:.1f} {ex:.1f},{ey:.1f}" stroke="{col}" stroke-width="{lw*0.5:.2f}" fill="none"/>')
        r2=R*0.22
        for m in range(9):
            b=math.radians(25+m*16)
            fx,fy=ex+math.cos(b)*r2, ey-math.sin(b)*r2*0.8
            els.append(f'<path d="M{ex:.1f},{ey:.1f} L{fx:.1f},{fy:.1f}" stroke="{col}" stroke-width="{lw*0.3:.2f}"/>')
            els.append(f'<circle cx="{fx:.1f}" cy="{fy:.1f}" r="{lw*0.75:.1f}" stroke="{col}" stroke-width="{lw*0.28:.2f}" fill="none"/>')
    # bracts at umbel base
    for s in (1,-1):
        els.append(f'<path d="M{tx:.1f},{ty:.1f} q{s*R*0.18:.1f},{R*0.05:.1f} {s*R*0.3:.1f},{R*0.22:.1f}" stroke="{col}" stroke-width="{lw*0.4:.2f}" fill="none"/>')
    # dissected leaves along stem
    for t,s in [(0.22,-1),(0.42,1),(0.6,-1)]:
        px,py=pts[int(t*50)]; ll=L*(0.26-0.06*t)
        a=math.radians(90+s*58)
        lp=curve(px,py,ll,a,-s*0.35,16)
        els.append(f'<path d="{P(lp)}" stroke="{col}" stroke-width="{lw*0.5:.2f}" fill="none"/>')
        for j in range(2,16,2):
            qx,qy=lp[j]; rx,ry=lp[j+1]; db=math.atan2(-(ry-qy),rx-qx); seg=ll*0.22*(1-j/18)
            for u in (1,-1):
                b=db+u*math.radians(50)
                l2=curve(qx,qy,seg,b,u*0.3,5)
                els.append(f'<path d="{P(l2)}" stroke="{col}" stroke-width="{lw*0.35:.2f}" fill="none"/>')
                for z in range(1,5):
                    zx,zy=l2[z]; c=db+u*math.radians(50)+u*0.8
                    els.append(f'<path d="M{zx:.1f},{zy:.1f} l{math.cos(c)*seg*0.22:.1f},{-math.sin(c)*seg*0.22:.1f}" stroke="{col}" stroke-width="{lw*0.28:.2f}"/>')
    return els
def grass(x0,y0,L,col,lw,n=7):
    els=[]
    for k in range(n):
        a=math.radians(82+k*3.5-12); bend=random.uniform(-0.35,0.35)
        g=curve(x0+k*6,y0,L*random.uniform(0.6,1.0),a,bend,24)
        els.append(f'<path d="{P(g)}" stroke="{col}" stroke-width="{lw*0.45:.2f}" fill="none" stroke-linecap="round"/>')
    # seed head
    hx,hy=curve(x0+20,y0,L*1.05,math.radians(88),0.2,24)[-1]
    for k in range(14):
        a=math.radians(70+k*3); 
        els.append(f'<ellipse cx="{hx+math.cos(a)*k*4:.1f}" cy="{hy+k*9:.1f}" rx="{lw*1.6:.1f}" ry="{lw*0.7:.1f}" transform="rotate(-60 {hx+math.cos(a)*k*4:.1f} {hy+k*9:.1f})" stroke="{col}" stroke-width="{lw*0.3:.2f}" fill="none"/>')
    return els

def cladonia_cup(x0,y0,L,col,lw):
    # pixie-cup lichen: slim stalk widening to a cup, tiny dots on rim
    els=[]; cw=L*0.32
    els.append(f'<path d="M{x0-L*0.04:.1f},{y0:.1f} C{x0-L*0.05:.1f},{y0-L*0.6:.1f} {x0-cw*0.5:.1f},{y0-L*0.8:.1f} {x0-cw:.1f},{y0-L:.1f}" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    els.append(f'<path d="M{x0+L*0.04:.1f},{y0:.1f} C{x0+L*0.05:.1f},{y0-L*0.6:.1f} {x0+cw*0.5:.1f},{y0-L*0.8:.1f} {x0+cw:.1f},{y0-L:.1f}" stroke="{col}" stroke-width="{lw}" fill="none" stroke-linecap="round"/>')
    els.append(f'<ellipse cx="{x0:.1f}" cy="{y0-L:.1f}" rx="{cw:.1f}" ry="{cw*0.28:.1f}" stroke="{col}" stroke-width="{lw*0.8:.2f}" fill="none"/>')
    for k in range(7):
        a=math.pi*k/6; els.append(f'<circle cx="{x0-cw*math.cos(a):.1f}" cy="{y0-L-cw*0.28*math.sin(a)-4:.1f}" r="{lw*0.9:.1f}" fill="{col}"/>')
    return els
def reindeer(x0,y0,L,ang,col,lw,depth=0):
    # branched reindeer lichen, dichotomous
    els=[]; pts=curve(x0,y0,L,ang,random.uniform(-0.25,0.25),8)
    els.append(f'<path d="{P(pts)}" stroke="{col}" stroke-width="{max(1.2,lw):.2f}" fill="none" stroke-linecap="round"/>')
    if depth<5:
        ex,ey=pts[-1]
        for s in (1,-1):
            els+=reindeer(ex,ey,L*0.74,ang+s*math.radians(random.uniform(22,34)),col,lw*0.8,depth+1)
    return els
def plants(w,h,col):
    els=[]
    els+=fern(w*0.70,h*0.99,h*0.80,math.radians(98),col,3.0)
    els+=umbel(w*0.4385,h*0.99,h*0.80,col,3.8)
    random.seed(11)
    els+=reindeer(w*0.13,h*0.99,h*0.075,math.radians(96),col,3.0)
    els+=reindeer(w*0.07,h*0.99,h*0.055,math.radians(104),col,2.6)
    els+=cladonia_cup(w*0.20,h*0.99,h*0.13,col,2.6)
    els+=cladonia_cup(w*0.235,h*0.99,h*0.09,col,2.4)
    els+=cladonia_cup(w*0.03+30,h*0.99,h*0.10,col,2.4)
    els.append(f'<path d="M{w*0.0+20:.1f},{h*0.99:.1f} L{w*0.27:.1f},{h*0.99:.1f}" stroke="{col}" stroke-width="2" stroke-linecap="round" opacity="0.5"/>')
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">'+''.join(els)+'</svg>'
    return svg_png(svg,w,h)

img=Image.new('RGB',(W,H),PAPER); d=ImageDraw.Draw(img)
band=pattern(W,620,GREEN,'#5d7566',0.5); img.paste(band,(0,0))
d.rectangle([0,620,W,634],fill=ORANGE)
text(d,(110,150),'PAVOL JOZEF ŠAFÁRIK UNIVERSITY IN KOŠICE','source-sans-3','600','normal',29,'#d4dccb',spacing=3)
text(d,(110,192),'BOTANICAL GARDEN','source-sans-3','600','normal',29,ORANGE,spacing=4)
text(d,(102,420),'Thaiszia','alegreya','600','normal',250,'#ffffff')
text(d,(110,528),'Journal of Botany','alegreya','400','italic',88,'#e9c9a8')
import numpy as _np
_a=_np.asarray(round_logo).astype(float); _m=_np.clip((255-_a[...,0])/255*1.6,0,1)*(_a[...,3]/255)
cream=Image.new('RGBA',round_logo.size,(243,234,216,255)); cream.putalpha(Image.fromarray((_m*255).astype('uint8')))
lgc=cream.resize((250,250),Image.LANCZOS); img.paste(lgc,(W-110-250,250),lgc)
pl=plants(1320,1230,'#62785b'); img.paste(pl,(40,690),pl)
for (tx,ty,ang) in [(556,1500,-7),(548,1200,5),(965,1420,-30)]:
    t=Image.new('RGBA',(120,38),(227,155,95,160)).rotate(ang,expand=True); img.paste(t,(tx,ty),t)
d=ImageDraw.Draw(img)
lx,ly,lw_,lh=860,1620,420,250
sh=Image.new('RGBA',(lw_+40,lh+40),(0,0,0,0)); ImageDraw.Draw(sh).rectangle([20,26,lw_+14,lh+20],fill=(0,0,0,60)); sh=sh.filter(ImageFilter.GaussianBlur(10)); img.paste(sh,(lx-20,ly-20),sh)
d=ImageDraw.Draw(img)
d.rectangle([lx,ly,lx+lw_,ly+lh],fill='#ffffff',outline='#cfc9b8',width=2)
text(d,(lx+30,ly+92),'Volume 36','alegreya','600','normal',56,INK)
text(d,(lx+30,ly+160),'Number 2 · 2026','alegreya','400','normal',46,INK)
text(d,(lx+30,ly+218),'eISSN 2644-5441','source-sans-3','400','normal',32,'#6b706a')
img.save('/home/claude/nahlady/Thaiszia-obalka-navrh-B.jpg',quality=90)
img.resize((700,1000)).save('/tmp/b2.jpg')
