"""Ateroskleróza XXX (2026), číslo 3–4 -> OJS native XML.
Zdroj: stránka Archív (vybrané články in extenso) a obsah čísla Obsah-5.pdf na webe LF UPJŠ (2. 1. 2027).
Autori sú uvedení tak ako na pôvodnom webe (priezvisko a iniciála). Abstrakty, pracoviská a strany zatiaľ nie sú,
PDF sú odkazy na pôvodný web. Obálka: univerzálna obálka časopisu (ats-obalka.jpg)."""
import base64, os
from xml.sax.saxutils import escape as e
H=os.path.dirname(os.path.abspath(__file__))
B='https://www.upjs.sk/app/uploads/sites/9/2026/12/'
D='2026-12-31'
# (súbor, sekcia, jazyk, anglický názov, slovenský názov, autori)
A=[
('Uvodnik-Pella-1.pdf','UV','sk',None,'Tridsať rokov časopisu Ateroskleróza – kontinuita poznania a vízia budúcnosti','Pella D., Kuchta M., Petrášová D.'),
('Trebisovsky-1.pdf','PC','en','High-Sensitivity Troponin I as an Early Diagnostic Marker of Periprocedural Myocardial Infarction – a Single-Centre Pilot Study','Vysokosenzitívny troponín I ako skorý diagnostický marker periprocedurálneho infarktu myokardu – pilotná štúdia jedného centra','Trebišovský M., Toporcer T., Homola M., Petrášová D., Bereš A., Lukačín Š., Kolesár A.'),
('Mihalov-1.pdf','PC','en','Exergaming as a tool to reduce sedentary behaviour in patients with heart failure','Exergaming ako nástroj redukcie sedavého správania u pacientov so srdcovým zlyhávaním','Mihaľov J., Zavacká M., Zelko A.'),
('Kovac-1.pdf','PC','en','Plant-Derived Bioactive Compounds and Esophagogastric Anastomotic Healing: Potential for Modulating Inflammation, Oxidative Stress, and Microcirculation','Rastlinné bioaktívne látky a hojenie ezofagogastrickej anastomózy: potenciál ovplyvnenia zápalu, oxidačného stresu a mikrocirkulácie','Kováč I., Matiová D., Miklóšová M., Belák'),
('Nerantzakis-1.pdf','PC','en','Advances in imunohistochemical and molecular diagnostics of early myocardial ischemia in sudden cardiac death','Pokroky v imunohistochemickej a molekulárnej diagnostike včasnej ischémie myokardu pri náhlom srdcovom úmrtí','Nerantzakis I., Farkašová Iannaccone S., Pristášová M., Briškárová V.'),
('Fedakova-1.pdf','PC','en','Systemic treatment of hidradenitis suppurativa and atherosclerosis','Systémová liečba hidradenitis suppurativa a ateroskleróza','Fedáková Z., Ivanková B., Nagyová V., Baloghová J.'),
('Homola-1.pdf','KAZ','en','Rare Presentation of ALCAPA in Adulthood: A Case Report','Raritná prezentácia ALCAPA v dospelosti – kazuistika','Homola M., Šafár P., Toporcer T., Trebišovský M., Petrášová D., Bereš A., Kolesár A.'),
('Beres-1.pdf','KAZ','en','Accessory Mitral Valve Tissue Causing Progressive Left Ventricular Outflow Tract Obstruction and Confounding Assessment of Aortic Stenosis in an Adult: A Case Report','Akcesórne tkanivo mitrálnej chlopne spôsobujúce progresívnu obštrukciu výtokového traktu ľavej komory a komplikujúce hodnotenie aortálnej stenózy u dospelého pacienta: kazuistika','Bereš A., Toporcer T., Petrášová D., Trebišovský M., Homola M., Kolesár A.'),
('Kuchta-Familiarna-hypercholesterolemia-1.pdf','AKT','sk',None,'Familiárna hypercholesterolémia u detí: prečo už nestačí čakať do adolescencie? Komentár ku konsenzu European Atherosclerosis Society 2026','Kuchta M.'),
('Kuchta-Od-BMI-1.pdf','AKT','sk',None,'Od BMI ku kardiometabolickému zdraviu detí s obezitou. Vybrané poznatky z kongresu European Childhood Obesity Group (ECOG) 2026 v Salzburgu','Kuchta M.'),
]
S=[('UV','ED','Úvodník','Editorial'),('PC','OA','Pôvodné články','Original articles'),('KAZ','CR','Kazuistiky','Case reports'),('AKT','NEWS','Aktuality','News')]
ii='<issue_identification><volume>30</volume><number>3-4</number><year>2026</year></issue_identification>'
cov=base64.b64encode(open(os.path.join(H,'ats-obalka.jpg'),'rb').read()).decode()
def names(s):
    out=[]
    for p in s.split(', '):
        p=p.strip().rstrip(',')
        bits=p.rsplit(' ',1)
        if len(bits)==2 and bits[1].endswith('.'): out.append((bits[1],bits[0]))
        else: out.append((p,''))   # bez iniciály (napr. „Belák“) – meno v poli givenname
    return out
x=['<?xml version="1.0" encoding="utf-8"?>','<issue xmlns="http://pkp.sfu.ca" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" published="1" current="1" access_status="1" xsi:schemaLocation="http://pkp.sfu.ca native.xsd">']
toc='https://www.upjs.sk/app/uploads/sites/9/2026/12/Obsah-5.pdf'
x.append(f'<description locale="sk">{e(f"<p><a href=\"{toc}\">Obsah čísla (PDF)</a></p>")}</description><description locale="en">{e(f"<p><a href=\"{toc}\">Table of contents (PDF)</a></p>")}</description>')
x+=[ii,f'<date_published>{D}</date_published><last_modified>{D}</last_modified>']
x.append('<sections>'+''.join(f'<section ref="{r}" seq="{i}" editor_restricted="0" meta_indexed="1" meta_reviewed="{0 if r in ("UV","AKT") else 1}" abstracts_not_required="1" hide_title="0" hide_author="0" abstract_word_count="0"><abbrev locale="sk">{r}</abbrev><abbrev locale="en">{ea}</abbrev><title locale="sk">{sk}</title><title locale="en">{en}</title></section>' for i,(r,ea,sk,en) in enumerate(S))+'</sections>')
x.append('<covers>'+''.join(f'<cover locale="{l}"><cover_image>ats-2026-3-4-{l}.jpg</cover_image><cover_image_alt_text>{t}</cover_image_alt_text><embed encoding="base64">{cov}</embed></cover>' for l,t in (('sk','Obálka: Ateroskleróza, ročník 30 (2026), číslo 3–4'),('en','Cover: Ateroskleróza, Vol. 30 (2026), No. 3–4')))+'</covers>')
x.append('<articles>')
aid=1
for i,(f,sec,lang,ten,tsk,au) in enumerate(A):
    n=800+i; ppl=names(au); loc=[lang]
    a=''
    for j,(g,fam) in enumerate(ppl):
        a+=f'<author include_in_browse="true" user_group_ref="Author" seq="{j}" id="{aid+j}"'+(' primary_contact="true"' if j==0 else '')+'>'+\
           f'<givenname locale="{lang}">{e(g)}</givenname>'+(f'<familyname locale="{lang}">{e(fam)}</familyname>' if fam else '')+'<country>SK</country><email></email></author>'
    t=(f'<title locale="en">{e(ten)}</title>' if ten else '')+f'<title locale="sk">{e(tsk)}</title>'
    x.append(f'<article locale="{lang}" date_submitted="{D}" status="3" submission_progress="" current_publication_id="{n}" stage="production"><id type="internal" advice="ignore">{n}</id>'
             f'<publication version="1" status="3" primary_contact_id="{aid}" seq="{i}" date_published="{D}" section_ref="{sec}" access_status="0"><id type="internal" advice="ignore">{n}</id>{t}'
             f'<copyrightYear>2026</copyrightYear><authors>{a}</authors><article_galley locale="{lang}" approved="false"><name locale="{lang}">PDF</name><seq>0</seq><remote src="{B}{f}"/></article_galley>{ii}</publication></article>')
    aid+=len(ppl)
x.append('</articles></issue>')
open(os.path.join(H,'ATS-2026-3-4.xml'),'w').write('\n'.join(x))
print(len(A),'článkov')
