import re,json
KWX=False
from xml.sax.saxutils import escape as e
W={}
for f in ('a35','a34','a33','c33','c34','c35'):
    t=open(f+'.txt').read(); t=re.sub(r'\s*\n\s*(?=https://doi)',' ',t)
    for b in re.split(r'\n(?=[^\n]{5,400}? \((?:ed\.|20\d\d)[^\n]*?Thaiszia – J)',t)[1:]:
        m=re.match(r'(.+?) \((20\d\d)\): (.+?)[.]? – Thaiszia – J\. Bot\. .*?: ?0*(\d+)[–-]0*(\d+)\..*?TJB(20\d\d-\d-\d\d)',b,re.S)
        if not m: print('??',b[:90]);continue
        k=m[6]; r=W.setdefault(k,{}); r.setdefault('title',re.sub(r'\s+',' ',m[3]).strip()); r['pp']=(m[4],m[5])
        a=re.search(r'\nAbstract:? ?(.+?)\s+Key ?words?:',b,re.S); kw=re.search(r'\sKey ?words?: ?(.+)',b)
        if a: r['ab']=re.sub(r'\s+',' ',a[1]).strip()
        if kw:
            s=kw[1].strip().rstrip('.'); r['kw']=[x.strip() for x in re.split(r';' if ';' in s else r',',s) if x.strip()]
def j(d): return json.load(open(f'cr/TJB{d}.json'))['message']
U='Department of Plant biology, Institute of Biology & Ecology, Faculty of Science, Pavol Jozef Šafárik University, Mánesova 23, SK-040 01 Košice, Slovakia'
UB=U.replace('Department of Plant biology','Department of Botany')
NR='Institute of Plant and Environmental Sciences, Slovak University of Agriculture, A. Hlinku 2, SK-94976 Nitra, Slovakia'
SAV='Institute of Botany, Plant Science and Biodiversity Center, Slovak Academy of Sciences, Dúbravská cesta 9, SK-845 23 Bratislava, Slovakia'
SOP='University of Sopron, Faculty of Forestry, Bajcsy-Zs. u. 4., H-9400 Sopron, Hungary'
KOB='Institute of Ecology of the Carpathians, National Academy of Sciences of Ukraine, Kozelnytska Str. 4, 79026 Lviv, Ukraine'
JAG='Institute of Botany, Faculty of Biology, Jagiellonian University, Gronostajowa 3, 30-387 Kraków, Poland'
AG='Slovak University of Agriculture in Nitra, Trieda A. Hlinku 2, 949 76 Nitra, Slovakia'
UIN='UIN Sunan Gunung Djati Bandung, West Java, 40614, Indonesia'
CIB='Cibodas Botanic Gardens, Research Centre for Plant Conservation, Botanic Gardens and Forestry, National Research and Innovation Agency, Cianjur, West Java, 43253, Indonesia'
TRO='Agricultural Academy, Research Institute of Mountain Stockbreeding and Agriculture, Troyan 5600, Bulgaria'
UMB='Faculty of Natural Sciences, Matej Bel University in Banská Bystrica, Tajovského 40, 974 01 Banská Bystrica, Slovakia'
KHO='M.G. Kholodny Institute of Botany, National Academy of Sciences of Ukraine, Kyiv, Ukraine'
AGE='Institute of Agroecology and Environmental Management of NAAS of Ukraine, 12 Metrolohichna Str., Kyiv, 03143, Ukraine'
MAR='Department of Plant Production and Genetics, Faculty of Agriculture, University of Maragheh, Maragheh, Iran'
BL='25 Impasse des Oponces, 43380 Blassac, France'
IBP='Institute of Botany, Academy of Sciences of the Czech Republic, CZ 252 43 Průhonice, Czech Republic'
FER='Ferenc Rákóczi II Transcarpathian Hungarian College of Higher Education, Berehove, Zakarpattia Oblast, Ukraine'
GRY='M.M. Gryshko National Botanical Garden, Kyiv, Ukraine'
DEB='Department of Botany, University of Debrecen, Egyetem tér 1., H-4032 Debrecen, Hungary'
HUN='HUN-REN–UD Conservation Biology Research Group, Department of Botany, Faculty of Science, University of Debrecen, Egyetem sq. 1, H-4032, Debrecen, Hungary'
BM='Department of Biology and Environmental Studies, Matej Bel University in Banská Bystrica, Tajovského 40, SK-97401 Banská Bystrica, Slovakia'
D=lambda a:('Matej','Dudáš',a)
A={
'2023-1-01':[('Tri','Cahyanto','Department of Biology, Faculty of Science and Technology, '+UIN),('Muhammad','Efendi',CIB),('Nisrina Khairun','Nisa','Department of Biology, Faculty of Science and Technology, '+UIN),('Hilmi','Nurhalim','Department of Biology, Faculty of Science and Technology, '+UIN),('Wiguna','Rahman',CIB),('Afriansyah','Fadillah','Integrated Laboratory, '+UIN)],
'2023-1-02':[(g,s,'Institute of Plant and Environmental Sciences, '+AG) for g,s in (('Katarína','Ražná'),('Ľuba','Ďurišová'),('Matúš','Kučka'),('Ľubomír','Harenčár'))]+[('Eva','Ivanišová','Institute of Food Sciences, '+AG),('Miroslav','Habán','Institute of Agronomic Sciences, '+AG),('Pavel','Hrubík','Dunajská 16, 949 11 Nitra, Slovakia')],
'2023-1-03':[('Vladimir V.','Kricsfalusy','School of Environment and Sustainability, University of Saskatchewan, 117 Science Place, Saskatoon, Saskatchewan, S7N 5C8 Canada')],
'2023-1-04':[('Aco','Teofilovski','Public Enterprise Nacionalni šumi, Sv. Kliment Ohridski, 68, MK-1000 Skopje, North Macedonia')],
'2023-1-05':[('Minko','Iliev',TRO),('Tatyana','Bozhanska',TRO)],
'2023-1-06':[('Norbert','Riezing','H-2851 Környe, Koltói Anna út 6, Hungary')],
'2023-1-07':[D(UB),('Pavol','Eliáš Jr.',NR),('Richard','Hrivnák',SAV),('Ivan','Jarolímek',SAV),('Angéla','Király','Völcsej, Fő u. 126., H-9462, Hungary'),('Gergely','Király',SOP),('Yuriy','Kobiv',KOB),('Nikola','Kotlárová',NR),('Denisa','Slabejová',SAV),('Vojtěch','Taraška','Moravian Museum, Department of Botany, Hviezdoslavova 29a, 602 00 Brno, Czechia')],
'2023-2-01':[('Peter','Turis',UMB),('Ingrid','Turisová',UMB),('Lyubov','Felbaba-Klushyna','Uzhhorod National University, Tolstoy Str. 44, 88018 Uzhhorod, Ukraine'),('Mykola M.','Voloshchuk','Carpathian Biosphere Reserve, Krasne Pleso 77, 90600 Rakhiv, Ukraine')],
'2023-2-02':[('Namita','Deka','Department of Botany, The Assam Royal Global University, Assam, India'),('Saranga Ranjan','Patgiri','Department of Microbiology, The Assam Royal Global University, Assam, India'),('Bidisha','Sharma','Department of Botany, Cotton University, Assam, India')],
'2023-2-03':[(g,s,'Department of Botany, Uzhhorod National University, 32 Voloshyn Str., Uzhhorod 88000, Ukraine') for g,s in (('Rostyslav','Sadygov'),('Lyubov','Felbaba-Klushyna'))],
'2023-2-04':[D(UB),('Artur','Górecki',JAG),('Richard','Hrivnák',SAV),('Yuriy','Kobiv',KOB),('Monika','Majerová',SAV),('Bořivoj','Malec','Ruda nad Moravou-Hostice 69, 789 63, Czech Republic'),('Grzegorz','Pacyna',JAG),('Artur','Pliszko',JAG)],
'2023-2-05':[('Pavol','Mártonfi','')],'2023-2-06':[D('')],
'2023-2-07':[('Pavel','Širka','Department of Phytology, Faculty of Forestry, Technical University in Zvolen, T.G. Masaryka 24, SK-960 01 Zvolen, Slovakia'),('Marko S.','Sabovljević','Institute for Botany and Botanical Garden, Faculty of Biology, University of Belgrade, Takovska 43, 11 000 Belgrade, Serbia','Department of Botany, Institute of Biology and Ecology, Faculty of Science, Pavol Jozef Šafárik University, Mánesova 23, 041 54 Košice, Slovakia')],
'2023-2-08':[],
'2024-1-01':[('Dana','Bernátová','Francúzskych partizánov 27, 038 61 Vrútky, Slovakia'),('Ladislava','Paštová',IBP),('Ján','Kliment','Textorisovej 3, 036 01 Martin, Slovakia'),('František','Krahulec',IBP)],
'2024-1-02':[('Katerina','Churkova',TRO),('Boryana','Churkova',TRO)],
'2024-1-03':[('Svitlana M.','Iemelianova','Department of Botany and Zoology, Faculty of Science, Masaryk University, Kotlářská 2, CZ-61137, Brno, Czech Republic','Department of Geobotany and Ecology, M. G. Kholodny Institute of Botany, National Academy of Sciences of Ukraine, Tereshchenkivska Str. 2, 01004 Kyiv, Ukraine'),('Liubov M.','Borsukevych','Botanical Garden of Ivan Franco National University of Lviv, Marka Cheremshyny Str. 44b, Lviv, Ukraine')],
'2024-1-04':[('Pavol','Eliáš Jr.',NR),('Samuel','Kšiňan',NR)],
'2024-1-05':[D(UB),('Pavol','Eliáš Jr.',NR),('Richard','Hrivnák',SAV),('Gergely','Király',SOP),('Yuriy','Kobiv',KOB),('Monika','Majerová',SAV),('Jana','Májeková',SAV),('Vlastimil','Mikoláš','Hanojská 4, SK-040 13 Košice, Slovakia'),('Artur','Pliszko',JAG),('András','Schmotzer','Bükk National Park Directorate, Sánc u. 6, H-3304 Eger, Hungary'),('Attila','Takács','University of Debrecen, Department of Botany, 4032 Debrecen, Egyetem tér 1., Hungary')],
'2024-2-01':[('Igor','Goncharenko','Institute for Evolutionary Ecology of NAS of Ukraine, 37 Lebedeva Str., Kyiv, 03143, Ukraine',AGE),('Tetiana','Dvirna','M.G. Kholodny Institute of Botany of NAS of Ukraine, 2 Tereshchenkivska Str., Kyiv, 01601, Ukraine'),('Igor','Tymochko',AGE),('Igor','Solomakha',AGE),('Olga','Bezrodnova','V.N. Karazin Kharkiv National University, 61022, 4 Svobody Sq., Kharkiv, Ukraine'),('Volodymyr','Solomakha',AGE,'NSC «Institute of Beekeeping named after P.I. Prokopovich» of NAAS of Ukraine, 19 Zabolotnoho Str., Kyiv, 03143, Ukraine')],
'2024-2-02':[('Myroslav V.','Shevera',KHO,FER),('Oleksandr I.','Shynder','M.M. Gryshko National Botanical Garden, National Academy of Sciences of Ukraine, Kyiv, Ukraine'),('Vitaliy P.','Kolomiychuk','O.V. Fomin Botanical Gardens of the Taras Shevchenko National University in Kyiv, Ukraine'),('Vira V.','Protopopova',FER,KHO),('Olena V.','Miskova',KHO),('Liudmyla G.','Lyubinska','Kamianets-Podilskyi Ivan Ohiienko National University, Kamianets-Podilskyi, Ukraine'),('Kateryna S.','Kalashnik','Institute of Marine Biology, National Academy of Sciences of Ukraine, Odesa, Ukraine'),('Lina O.','Karmyzova','Oles Honchar Dnipro National University, Dnipro, Ukraine')],
'2024-2-03':[('Pavol','Eliáš Jr.',NR)],
'2024-2-04':[D(U),('Mariana','Eliášová','Administration of Ponitrie Protected Landscape Area, Samova 3, SK-949 01 Nitra, Slovakia'),('Pavol','Eliáš Jr.',NR),('Lyubov','Felbaba-Klushyna','Department of Botany, Uzhhorod National University, Voloshyna Street 32, 88000, Uzhhorod, Ukraine'),('Gusztáv','Jakab','Department of Environmental and Landscape Geography, Eötvös Loránd University, Egyetem tér 1–3., H-1053 Budapest, Hungary'),('Gergely','Király',SOP),('Vlastimil','Mikoláš','Hanojská 4, SK-040 13 Košice, Slovakia'),('Artur','Pliszko',JAG),('Jozef','Suja','Mládežnícka 25, 974 04 Banská Bystrica, Slovakia'),('Attila','Takács',DEB),('Monika','Tóthová','Institute of Agronomical Sciences, Slovak University of Agriculture, A. Hlinku 2, SK-94976 Nitra, Slovakia'),('Peter','Tóth','bioTomal, s.r.o., Rúbaň 176, SK-94136 Rúbaň, Slovakia'),('Ingrid','Turisová',BM),('Peter','Turis',BM)],
'2025-1-01':[('Naser','Sabaghnia',MAR),('Farid Normand','Moayed','Natural Resources and Agricultural Researches Center of East Azerbaijan Province, Tabriz, Iran'),('Mohsen','Janmohammadi',MAR)],
'2025-1-02':[('Vincent','Hugonnot',BL),('Florine','Pépin',BL),('Johannes','Enroth','Botanical Museum, P.O. Box 7, FI-00014 University of Helsinki, Finland')],
'2025-1-03':[('Richard','Hrivnák',SAV)],
'2025-1-04':[D(U),('Norbert','Bauer','Department of Botany, Hungarian National Museum Public Collection Centre, Budapest–Hungarian Natural History Museum, H-1087 Budapest, Könyves Kálmán krt. 40, Hungary'),('Pavol','Eliáš Jr.',NR),('Angéla','Király','A-7301, Austria, Deutschkreutz, Arbeitergasse 140'),('Gergely','Király',SOP),('Szabolcs','Kis',HUN),('Attila','Molnár V.',HUN),('Štefan','Týr','Institute of Crop Production, Slovak University of Agriculture, A. Hlinku 2, 949 76 Nitra, Slovakia')],
'2025-2-01':[('Miloslav','Studnička','Ostravská 675, CZ 460 14 Liberec, Czech Republic')],
'2025-2-02':[('Attila','Mesterházy','H-9500, Hunyadi utca 55., Celldömölk, Hungary'),('Norbert','Bauer','Department of Botany, HNM Public Collection Centre, Hungarian Natural History Museum, H-1087 Budapest, Könyves Kálmán krt. 40, Hungary'),('Gergely','Király',SOP)],
'2025-2-03':[('Vasyl','Shevchyk','Kaniv Nature Reserve, Kaniv, Ukraine'),('Oleksandr','Shynder',GRY),('Halyna','Chorna','Pavlo Tychyna Uman State Pedagogical University, Uman, Ukraine'),('Mykola','Shumyk',GRY)],
'2025-2-04':[('Vincent','Hugonnot',BL),('Florine','Pépin',BL)],
'2025-2-05':[D(U),('Pavol','Eliáš Jr.',NR),('Matúš','Hrivnák','Department of Phytology, Faculty of Forestry, Technical university in Zvolen, T. G. Masaryka 24, SK-960 01 Zvolen, Slovakia'),('Richard','Hrivnák',SAV),('Adam','Kantor',SAV),('Angéla','Király','Infinum Privatschule, Hetzendorfer Straße 77, A-1120 Wien, Austria'),('Gergely','Király',SOP),('Artur','Pliszko',JAG)]}
EX={'2023-2-05':('Associate professor Dr. Sergej Mochnacký – 70 years','155','158'),'2023-2-06':('70th life anniversary of Vlastimil Mikoláš – one of the founders of Thaiszia – Journal of Botany','159','162'),'2023-2-07':('Errata to: Bryophyte flora of the Košice Zoo (E Slovakia)','163','163'),'2023-2-08':('List of reviewers for Thaiszia – Journal of Botany','164','165')}
for k,(t,a,b) in EX.items():
    W[k]={'title':t,'pp':(a,b),'misc':1}
    if k<'2023-2-07':
        W[k]['ab']=re.sub(r'\s+',' ',re.sub(r'<[^>]+>','',j(k).get('abstract',''))).strip()
# ORCID podľa Crossrefu
import unicodedata
nz=lambda s:re.sub(r'[^a-z]','',unicodedata.normalize('NFD',s).encode('ascii','ignore').decode().lower())
O={};warn=[]
for k in W:
    if k in('2023-2-07','2023-2-08'):continue
    for c in j(k).get('author',[]):
        if c.get('ORCID'):
            fam=nz((c.get('family') or '').replace('Jr.','')) or nz(c.get('given','')); 
            O.setdefault((fam,nz(c.get('given','').replace('Jr.',''))[:3]),set()).add(c['ORCID'].split('/')[-1])
def orc(g,s):
    if s=='Májeková': return ''
    v=O.get((nz(s.replace('Jr.','').replace(' V.','')),nz(g)[:3]))
    if v and len(v)>1: warn.append((g,s,v)); return ''
    return next(iter(v)) if v else ''
I=[('2023-1',33,'2023-05-22'),('2023-2',33,'2023-12-15'),('2024-1',34,'2024-06-14'),('2024-2',34,'2024-12-16'),('2025-1',35,'2025-06-25'),('2025-2',35,'2025-11-27')]
SEC='<section ref="ART" seq="0" editor_restricted="0" meta_indexed="1" meta_reviewed="1" abstracts_not_required="0" hide_title="0" hide_author="0" abstract_word_count="0"><abbrev locale="en">ART</abbrev><abbrev locale="sk">ČL</abbrev><title locale="en">Articles</title><title locale="sk">Články</title></section>'
SM='<section ref="MISC" seq="1" editor_restricted="1" meta_indexed="1" meta_reviewed="0" abstracts_not_required="1" hide_title="0" hide_author="0" abstract_word_count="0"><abbrev locale="en">MISC</abbrev><abbrev locale="sk">RÔZ</abbrev><title locale="en">Miscellaneous</title><title locale="sk">Rôzne</title></section>'
if __name__=='__main__':
    aid=1;n=500;rep=[]
    for iss,vol,d in I:
        y,no=iss.split('-');ks=sorted(k for k in W if k.startswith(iss))
        x=['<?xml version="1.0" encoding="utf-8"?>','<issue xmlns="http://pkp.sfu.ca" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" published="1" current="0" access_status="1" xsi:schemaLocation="http://pkp.sfu.ca native.xsd">']
        ii=lambda t:f'<{t}><volume>{vol}</volume><number>{no}</number><year>{y}</year></{t}>'
        x+=[ii('issue_identification'),f'<date_published>{d}</date_published><last_modified>{d}</last_modified>','<sections>'+SEC+(SM if iss=='2023-2' else '')+'</sections>','<articles>']
        for i,k in enumerate(ks):
            w=W[k];n+=1;au='';p=aid
            for q,a in enumerate(A[k]):
                g,s,*af=a;o=orc(g,s)
                au+=f'<author include_in_browse="true" user_group_ref="Author" seq="{q}" id="{aid}"{" primary_contact=\"true\"" if q==0 else ""}><givenname locale="en">{g}</givenname><familyname locale="en">{s}</familyname>'+''.join(f'<affiliation><name locale="en">{e(z)}</name></affiliation>' for z in af if z)+'<email></email>'+(f'<orcid>https://orcid.org/{o}</orcid>' if o else '')+'</author>'
                aid+=1
            pc=f' primary_contact_id="{p}"' if A[k] else ''
            doi='' if k in('2023-2-07','2023-2-08') else f'<id type="doi" advice="update">10.33542/TJB{k}</id>'
            pg=w['pp'][0]+('–'+w['pp'][1] if w['pp'][1]!=w['pp'][0] else '')
            kw='<keywords locale="en">'+''.join(f'<keyword><name>{e(z)}</name></keyword>' for z in w['kw'])+'</keywords>' if w.get('kw') and KWX else ''
            x.append(f'<article locale="en" date_submitted="{d}" status="3" submission_progress="" current_publication_id="{n}" stage="production"><id type="internal" advice="ignore">{n}</id><publication version="1" status="3"{pc} seq="{i}" date_published="{d}" section_ref="{"MISC" if w.get("misc") else "ART"}" access_status="0"><id type="internal" advice="ignore">{n}</id>{doi}<title locale="en">{e(w["title"])}</title>'+(f'<abstract locale="en">{e("<p>"+w["ab"]+"</p>")}</abstract>' if w.get('ab') else '')+f'<licenseUrl>https://creativecommons.org/licenses/by-nc-nd/4.0/</licenseUrl><copyrightHolder locale="en">Thaiszia – Journal of Botany</copyrightHolder><copyrightYear>{y}</copyrightYear>{kw}'+(f'<authors>{au}</authors>' if au else '')+f'{ii("issue_identification")}<pages>{pg}</pages></publication></article>')
            rep.append((k,pg,len(A[k]),sum(bool(orc(*a[:2])) for a in A[k]),len(w.get('ab','')),len(w.get('kw',[])),w['title'][:60]))
        x.append('</articles></issue>');open(f'TJB-{iss}.xml','w').write('\n'.join(x))
    json.dump({f'10.33542/TJB{k}' if k<'2023-2-07' or k>'2023-2-08' else w['title']:dict(k=k,kw=w.get('kw',[])) for k,w in W.items()},open('kw.json','w'),ensure_ascii=False)
    for r in rep:print(*r)
    print(set(map(str,warn)))
    # porovnanie názvov a autorov s Crossrefom
    for k in sorted(W):
        if k in('2023-2-07','2023-2-08'):continue
        c=j(k); 
        if nz(c['title'][0])[:60]!=nz(W[k]['title'])[:60]: print('TITLE',k,c['title'][0][:90])
        fa=[nz(z.get('family','').replace('Jr.','')) for z in c.get('author',[])]; ma=[nz(a[1].replace('Jr.','')) for a in A[k]]
        if fa!=ma: print('AUT',k,'CR',fa,'PDF',ma)
