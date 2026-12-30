import re
p='/home/claude/build2/thaisziaTheme/styles/gc-base.css'
s=open(p).read()
stats={'serif':0,'sans':0,'case':0}
def fs(decl):
    m=re.search(r'font-size:\s*([\d.]+)px',decl); return float(m.group(1)) if m else None
def proc(m):
    sel,decl=m.group(1),m.group(2)
    if sel.strip().startswith('@'): return m.group(0)
    size=fs(decl)
    big = (size is not None and size>=19) or (size is None and re.search(r'\bh1\b|\bh2\b|page_title|__title\b|gc-h2|__num\b',sel) and 'font-family' in decl)
    usescond=re.search(r'font-family:\s*var\(--gc-(cond|serif)\)',decl)
    if usescond:
        if big:
            decl=re.sub(r'font-family:\s*var\(--gc-(cond|serif)\)','font-family: var(--thz-serif)',decl)
            decl=re.sub(r'text-transform:\s*uppercase','text-transform: none',decl)
            decl=re.sub(r'letter-spacing:\s*[^;]+','letter-spacing: .005em',decl)
            decl=re.sub(r'font-weight:\s*[5-7]00','font-weight: 400',decl)
            if size: decl=re.sub(r'font-size:\s*[\d.]+px',f'font-size: {round(size*1.12,1)}px',decl,count=1)
            stats['serif']+=1
        else:
            decl=re.sub(r'font-family:\s*var\(--gc-(cond|serif)\)','font-family: var(--thz-sans)',decl)
            if size: decl=re.sub(r'font-size:\s*[\d.]+px',f'font-size: {round(size*0.86,1)}px',decl,count=1)
            decl=re.sub(r'font-weight:\s*700','font-weight: 600',decl)
            stats['sans']+=1
    elif big and re.search(r'text-transform:\s*uppercase',decl):
        decl=re.sub(r'text-transform:\s*uppercase','text-transform: none',decl)
        decl=re.sub(r'letter-spacing:\s*[^;]+','letter-spacing: .005em',decl)
        decl=re.sub(r'font-weight:\s*[5-7]00','font-weight: 400',decl)
        stats['case']+=1
    return sel+'{'+decl+'}'
s=re.sub(r'([^{}]+)\{([^{}]*)\}',proc,s)
# colours
rep={'rgba(23, 45, 74,':'rgba(59, 83, 69,','rgba(19, 40, 90,':'rgba(52, 76, 62,','rgba(11, 21, 38,':'rgba(22, 32, 26,',
 '#13285a':'#2f4a3b','#172d4a':'#3b5345','#c9d1e3':'#d4dccb','#aeb8cf':'#b9c6ad','#d6c752':'#b9a54c','#b8a93a':'#a6923f',
 '#E2D467':'#c9b55a','#e2d467':'#c9b55a','#14305e':'#2f5340','#0b1526':'#1f2b26','#111b2d':'#1f2420','#1d2433':'#1f2420',
 '#3a4150':'#3e453f','#5a6070':'#6b706a','#636a76':'#6b706a','#1d4fd0':'#2f6b4a',
 '#dde1e7':'#dcd9cf','#d8dadf':'#dcd9cf','#c3c9d2':'#c5c2b6','#b9bdc6':'#c5c2b6','#eef0f3':'#efede5','#eef0f2':'#efede5',
 '#e7e8ea':'#ecebe4','#ecedee':'#ecebe4','#f2f3f4':'#f4f3ee','#f4f5f7':'#f5f4ef','#f3f4f6':'#f4f3ee','#dcdde0':'#dddbd2','#b0b1b4':'#a9aba6','#8a8c91':'#8a8d86'}
for a,b in rep.items(): s=s.replace(a,b)
s=s.replace('Geographia Cassoviensis – journal style sheet','Thaiszia – Journal of Botany: layout of the GC theme (from the GC journal style sheet gcass.css 1.3.0), recoloured and set in Crimson Text + Inter')
open(p,'w').write(s); print(stats)
