import re,math,random
src=open('index.html').read()
P,G,A,S,BG='#3a2236','#c8ad84','#94485b','#f2e8e8','#f8f5f0'
src=src.replace('--navy:#172d55',f'--navy:{P}').replace('--gold:#c9b55a',f'--gold:{G}').replace('--wine:#8a2f3c',f'--wine:{A}').replace('--wine-soft:#f4e9ea',f'--wine-soft:{S}').replace('--bg:#f7f5f1',f'--bg:{BG}')
src=src.replace('linear-gradient(100deg,var(--navy) 0%,#1f3a68 55%,#5b2d45 100%)','linear-gradient(110deg,#2c1929 0%,#3a2236 60%,#4a2c40 100%)')
for a,b in [('rgba(23,45,85,.55)','rgba(44,25,41,.55)'),('rgba(23,45,85,.18)','rgba(58,34,54,.16)'),('background:#11223f','background:#2a1726'),('#d6dcea','#e4d7dc'),('#c4cbdb','#cdbcc4'),('#f1dfe2','#f3e1e5'),('#98a3ba','#a8939f'),('#dfe4ee','#ece1e5')]:
    src=src.replace(a,b)
# nav underline thinner & gold, sub box -> primary
src=src.replace('nav{background:#fff;border-bottom:3px solid var(--wine)}','nav{background:#fff;border-bottom:1px solid var(--gold)}')
src=src.replace('aside .box.sub{background:var(--wine)','aside .box.sub{background:var(--navy)')
src=src.replace('aside .box.sub a{display:block;text-align:center;background:#fff;color:var(--wine)','aside .box.sub a{display:block;text-align:center;background:var(--gold);color:var(--navy)')
src=src.replace('.art{background:#fff;border:1px solid var(--line);border-left:3px solid var(--wine)','.art{background:#fff;border:1px solid var(--line);border-left:2px solid var(--gold)')

random.seed(7)
out_dots=[99,[]]
def tree(x,y,ang,length,w,depth,out,col):
    if depth==0 or length<6: return
    x2=x+length*math.cos(ang); y2=y+length*math.sin(ang)
    bend=random.uniform(-.25,.25)
    cx=x+length*.5*math.cos(ang+bend); cy=y+length*.5*math.sin(ang+bend)
    out.append(f'<path d="M{x:.1f} {y:.1f} Q{cx:.1f} {cy:.1f} {x2:.1f} {y2:.1f}" stroke="{col}" stroke-width="{w:.2f}" fill="none" stroke-linecap="round"/>')
    if depth>=out_dots[0]: out_dots[1].append((x2,y2,w))
    spread=random.uniform(.38,.55)
    tree(x2,y2,ang-spread,length*random.uniform(.68,.8),w*.72,depth-1,out,col)
    tree(x2,y2,ang+spread*random.uniform(.8,1.1),length*random.uniform(.6,.76),w*.66,depth-1,out,col)
    return (x2,y2)
def vessel(x,y,ang,L,w,d,col,seed,dots=0,dc=None):
    random.seed(seed);o=[];out_dots[0]=d-dots+1 if dots else 99;out_dots[1]=[];tree(x,y,ang,L,w,d,o,col)
    o+= [f'<circle cx="{a:.1f}" cy="{b:.1f}" r="{max(1.4,ww*.75):.1f}" fill="{dc}"/>' for a,b,ww in out_dots[1]]
    return ''.join(o)

# logo: thin circle, serif A, fine branch
br=vessel(34,56,-math.pi/2,13,2.4,4,A,3,1,G)
logo=f'''<svg class="mark" viewBox="0 0 68 68">
 <circle cx="34" cy="34" r="32" fill="none" stroke="{P}" stroke-width="1.2"/>
 <circle cx="34" cy="34" r="28.5" fill="none" stroke="{G}" stroke-width=".8"/>
 <g opacity=".9">{br}</g>
</svg>'''
src=re.sub(r'<svg class="mark".*?</svg>',logo,src,flags=re.S)

# cover
c=vessel(105,246,-math.pi/2,44,4.6,6,A,11,2,G)
cover=f'''<svg width="210" height="297" viewBox="0 0 210 297">
 <rect width="210" height="297" fill="{BG}"/>
 <rect x="9" y="9" width="192" height="279" fill="none" stroke="{G}" stroke-width=".7"/>
 <text x="105" y="44" text-anchor="middle" font-family="Lora" font-size="22" fill="{P}" font-weight="500">Ateroskleróza</text>
 <line x1="80" y1="54" x2="130" y2="54" stroke="{G}" stroke-width=".8"/>
 <text x="105" y="67" text-anchor="middle" font-family="Source Sans 3" font-size="7.5" fill="#7a6a72" letter-spacing="1.6">ROČNÍK 30 · 2026 · ČÍSLO 1–2</text>
 <g opacity=".92">{c}</g>
 <circle cx="0" cy="0" r="0"/>
 <text x="105" y="272" text-anchor="middle" font-family="Source Sans 3" font-size="7" fill="#7a6a72" letter-spacing="1.4">LEKÁRSKA FAKULTA UPJŠ V KOŠICIACH</text>
</svg>'''
src=re.sub(r'<div class="cover">\s*<svg.*?</svg>',f'<div class="cover">{cover}',src,flags=re.S)
src=src.replace('.cover{width:210px;height:297px;background:#fff;','.cover{width:210px;height:297px;background:#fff;border:1px solid var(--line);')
# hero art
h=vessel(560,700,-math.pi/2-.15,170,9,8,'#fff',11)
hero=f'<svg class="bgart" width="900" height="700" viewBox="0 0 900 700" style="right:-60px;top:-40px;opacity:.09">{h}</svg>'
src=re.sub(r'<svg class="bgart".*?</svg>',hero,src,flags=re.S)
open('v4.html','w').write(src)
