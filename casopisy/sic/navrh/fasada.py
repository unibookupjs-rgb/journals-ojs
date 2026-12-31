def facade(W=1440,H=340,portal=905):
    o=[];a=o.append
    L=lambda x1,y1,x2,y2,w=1:a(f'<path d="M{x1:.1f} {y1:.1f}L{x2:.1f} {y2:.1f}" stroke-width="{w}"/>')
    R=lambda x,y,w,h,s=1:a(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" stroke-width="{s}"/>')
    def arch(cx,w,base,spring,s=1):
        r=w/2;a(f'<path d="M{cx-r:.1f} {base}V{spring}A{r:.1f} {r:.1f} 0 0 1 {cx+r:.1f} {spring}V{base}Z" stroke-width="{s}"/>')
    import math
    # levels
    g0=H; belt=196; corn=52
    for y,w in((belt,1.6),(belt+5,.8),(belt-8,.8),(corn,1.8),(corn+5,.8),(corn+17,1.2)):L(0,y,W,y,w)
    x=0
    while x<W: R(x,corn+7,5,8,.7);x+=11
    bay=104
    k=math.ceil(portal/bay)
    cs=[portal+i*bay for i in range(-k,int((W-portal)/bay)+2)]
    for cx in cs:
        p=cx==portal
        # piano nobile window
        arch(cx,50,180,118,1.3);arch(cx,38,180,118,.8);L(cx,99,cx,180,.8);L(cx-19,118,cx+19,118,.8);L(cx-19,148,cx+19,148,.6)
        R(cx-31,180,62,7,1);a(f'<path d="M{cx-4} 92L{cx-6} 80H{cx+6}L{cx+4} 92" stroke-width=".9"/>')
        for s in(-1,1):
            q=cx+s*38;R(q-5,92,10,96,.9);R(q-7,86,14,6,.9);R(q-7,183,14,5,.8);L(q-1.7,95,q-1.7,180,.5);L(q+1.7,95,q+1.7,180,.5)
        # attic windows
        R(cx-17,4,34,38,1);L(cx,4,cx,42,.7);L(cx-17,20,cx+17,20,.7);R(cx-21,42,42,4,.8)
        if not p:
            for d in(-22,22):
                arch(cx+d,30,H-28,248,1.2);arch(cx+d,22,H-28,248,.7)
                for j in(-6,0,6):L(cx+d+j,240 if j==0 else 243,cx+d+j,H-28,.6)
                for t in range(20,161,20):
                    c,s=math.cos(math.radians(t)),math.sin(math.radians(t))
                    L(cx+d+15*c,248-15*s,cx+d+21*c,248-21*s,.6)
    # rustication between
    for i,y in enumerate(range(212,H-20,13)):
        for cx in cs:
            if cx==portal: continue
            nb=cx+bay
            if nb==portal: L(cx+44,y,portal-52,y,.6)
            elif cx-bay==portal: L(portal+52,y,cx-44,y,.6);L(cx+44,y,nb-44,y,.6)
            else: L(cx+44,y,nb-44,y,.6)
            L(cx+52+(4 if i%2 else -2),y,cx+52+(4 if i%2 else -2),y+13,.5)
    L(0,H-22,W,H-22,1)
    # portal
    c=portal
    arch(c,46,H,262,1.6);arch(c,38,H,262,.9);L(c,243,c,H,.9)
    for s in(-1,1):
        for y0,h in((270,26),(302,30)):R(c+s*9.5-6,y0,12,h,.7)
        q=c+s*37
        R(q-6,232,12,H-232-16,1.2);R(q-9,226,18,6,1.1);R(q-10,H-16,20,16,1.1)
        for j in(-3,0,3):L(q+j,234,q+j,H-18,.5)
    R(c-52,216,104,10,1.3);L(c-50,221,c+50,221,.6)
    a(f'<path d="M{c-58} 216L{c} 190L{c+58} 216Z" stroke-width="1.6"/><path d="M{c-42} 212L{c} 195L{c+42} 212Z" stroke-width=".8"/>')
    return f'<svg viewBox="0 0 {W} {H}" width="{W}" height="{H}" fill="none" stroke="#5f1f5e">'+''.join(o)+'</svg>'
