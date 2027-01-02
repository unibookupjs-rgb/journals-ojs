"""Obsah časopisu Ateroskleróza prevzatý zo stránky časopisu na webe LF UPJŠ (2. 1. 2027) -> obsah.json pre nastavenia OJS.
Pôvodný web: https://www.upjs.sk/lekarska-fakulta/fakulta/casopisy-vydavane-lf/ateroskleroza/
Anglické texty sú preklad slovenských (pôvodný web je len po slovensky)."""
import json
U='https://www.upjs.sk/app/uploads/sites/9/'
def a(u,t):return f'<a href="{u}">{t}</a>'
P=lambda *x:'\n'.join(f'<p>{i}</p>' for i in x)
UL=lambda *x:'<ul>\n'+'\n'.join(f'<li>{i}</li>' for i in x)+'\n</ul>'
def people(l,one=False):return f'<ul class="ats-people{" ats-people--one" if one else ""}">\n'+'\n'.join(f'<li><strong>{n}</strong>{t}</li>' for n,t in l)+'\n</ul>'
def mail(m):return a('mailto:'+m,m)
PET='darina.petrasova@upjs.sk'; SMR='smrekovadagmar1@gmail.com'
FORM='http://www.lf.upjs.sk/casopisy/Ateroskleroza/'
sk,en={},{}

sk['description']=P('Časopis <strong>Ateroskleróza</strong> uverejňuje vedecké články zo základného i aplikovaného výskumu zameraného na štúdium etiológie, patogenézy, kliniky a liečby aterosklerózy a tiež zo štúdia čo najširšieho spektra jej rizikových faktorov. Každý článok je recenzovaný.',
 'Časopis je kontinuálne vydávaný od roku 1997. Vychádza 2× ročne v dvoch dvojčíslach. Vydavateľom od roku 2003 je Lekárska fakulta UPJŠ v Košiciach a odborným spolugarantom je Sekcia pre aterosklerózu SSKB, o. z. SLS.')
en['description']=P('<strong>Ateroskleróza</strong> (Atherosclerosis) publishes scientific articles from basic and applied research on the etiology, pathogenesis, clinical aspects and treatment of atherosclerosis, as well as on the widest possible range of its risk factors. Every article is peer reviewed.',
 'The journal has been published continuously since 1997, twice a year as two double issues. Since 2003 it has been published by the Faculty of Medicine, Pavol Jozef Šafárik University in Košice; its professional co-guarantor is the Atherosclerosis Section of the Slovak Society of Clinical Biochemistry (SSKB), Slovak Medical Association.')

RUB_SK=['Úvodník','Výročia a jubileá','Pôvodné články','Prehľadové články','Kazuistiky','Aktuality','Konferencie','Informácie a komentáre']
RUB_EN=['Editorial','Anniversaries and jubilees','Original articles','Review articles','Case reports','News','Conferences','Information and comments']
IDX='CIBA Med, Copernicus, Bibliographia Medica Slovaca, Slovenská národná bibliografia, Národní knihovna České republiky'
sk['about']=P('Časopis Ateroskleróza uverejňuje vedecké články zo základného i aplikovaného výskumu zameraného na štúdium etiológie, patogenézy, kliniky a liečby aterosklerózy a tiež zo štúdia čo najširšieho spektra jej rizikových faktorov. Každý článok je recenzovaný.',
 'Časopis sa prioritne zameriava na problematiku aterosklerózy, jej metabolizmu, kliniky a liečby zo širšieho odborného klinického, teoretického aj experimentálneho pohľadu. Okrem pôvodných a prehľadových prác sú uverejňované aj ďalšie zaujímavosti z hlavnej oblasti záujmu.',
 'Časopis je kontinuálne vydávaný od roku 1997. Vychádza 2× ročne v dvoch dvojčíslach. Vydavateľom od roku 2003 je Lekárska fakulta UPJŠ v Košiciach a odborným spolugarantom je Sekcia pre aterosklerózu SSKB, o. z. SLS. Do roku 2003 bol vydávaný pod SSKB, o. z. SLS ('+a('http://www.sskb.sk','www.sskb.sk')+').')+\
 '\n<h2>Rubriky</h2>\n'+UL(*RUB_SK)+'\n<h2>Údaje o časopise</h2>\n'+\
 '<dl class="ats-num ats-data">\n'+'\n'.join(f'<dt>{k}</dt><dd>{v}</dd>' for k,v in [
  ('Citačná skratka','Ateroskleroza'),('ISSN','1335-2253'),('Registrácia MK SR','EV 709/08'),
  ('Indexovaný v databázach',IDX),('Vydáva','UPJŠ LF, Trieda SNP 1, 040 11 Košice'),
  ('Periodicita','2× ročne ako dvojčíslo (1–2, 3–4), každé v náklade 200 ks'),('Cena','8,00 EUR/ks (plus poštovné); objednávky a predplatné prijíma vydavateľstvo'),
  ('Akvizícia','RNDr. Darina Petrášová, PhD., '+mail(PET)),('Technická a grafická úprava','Dagmar Smreková, '+mail(SMR)),
  ('Výroba','Equilibria, s. r. o., Letná 42, 040 01 Košice')])+'\n</dl>'
en['about']=P('Ateroskleróza (Atherosclerosis) publishes scientific articles from basic and applied research on the etiology, pathogenesis, clinical aspects and treatment of atherosclerosis, as well as on the widest possible range of its risk factors. Every article is peer reviewed.',
 'The journal focuses primarily on atherosclerosis, its metabolism, clinical aspects and treatment from a broad clinical, theoretical and experimental perspective. Besides original and review papers, it also publishes other items of interest from its main field.',
 'The journal has been published continuously since 1997, twice a year as two double issues. Since 2003 it has been published by the Faculty of Medicine, Pavol Jozef Šafárik University in Košice; its professional co-guarantor is the Atherosclerosis Section of the Slovak Society of Clinical Biochemistry (SSKB), Slovak Medical Association. Until 2003 it was published by SSKB ('+a('http://www.sskb.sk','www.sskb.sk')+').')+\
 '\n<h2>Sections</h2>\n'+UL(*RUB_EN)+'\n<h2>Journal details</h2>\n'+\
 '<dl class="ats-num ats-data">\n'+'\n'.join(f'<dt>{k}</dt><dd>{v}</dd>' for k,v in [
  ('Citation abbreviation','Ateroskleroza'),('ISSN','1335-2253'),('Registration','EV 709/08 (Ministry of Culture of the Slovak Republic)'),
  ('Indexed in',IDX),('Publisher','UPJŠ LF, Trieda SNP 1, 040 11 Košice, Slovakia'),
  ('Frequency','twice a year as a double issue (1–2, 3–4), 200 copies each'),('Price','EUR 8.00 per copy (plus postage); orders and subscriptions are handled by the publisher'),
  ('Acquisition','RNDr. Darina Petrášová, PhD., '+mail(PET)),('Technical and graphic editing','Dagmar Smreková, '+mail(SMR)),
  ('Production','Equilibria, s. r. o., Letná 42, 040 01 Košice')])+'\n</dl>'

BOARD=[('DRAVECKÁ Ingrid','Košice'),('GAJDOŠ Martin','Bratislava'),('GALAJDA Peter','Martin'),('GONSORČÍK Jozef','Košice'),('MOKÁŇ Marián','Martin'),
 ('MOLČÁNYIOVÁ Angela','Košice'),('PETRÁŠOVÁ Darina','Košice'),('PULLMANN Rudolf','Martin'),('SCHUSTEROVÁ Ingrid','Košice'),('VALOČIK Gabriel','Košice')]
CONS=[('BREWER, H. B.','USA'),('CAMEJO, G.','Sweden'),('CARMELIET, P.','Belgium'),('CATAPANO, A. I.','Italy'),('CORSINI, A.','Italy'),('DeCATERINA','Italy'),
 ('DURRINGTON, P. N.','UK'),('FRUCHART, J. C.','France'),('GRETEN, H.','Germany'),('GRUNDY, S.','USA'),('HANEFELD, M. G.','Germany'),('HANSSON, G. K.','Sweden'),
 ('JAROSS, W.','Germany'),('PAOLETTI, R.','Italy'),('ROSSENEU, M.','Belgium'),('SHEPHERD, J.','UK'),('SVAČINA, Š.','Czech Republic'),('STOŽICKÝ, F.','Czech Republic'),
 ('VYBRAŃSKA, I.','Poland'),('YAMAMOTO, A.','Japan'),('ŽÁK, A.','Czech Republic')]
def board(lang):
    c='SR' if lang=='sk' else 'Slovakia'
    h=('Šéfredaktor','Zástupca šéfredaktora','Redakčná rada','Editorial consultants','Informácie redakčnej rady (PDF)') if lang=='sk' else ('Editor-in-Chief','Deputy Editor-in-Chief','Editorial Board','Editorial consultants','Information of the Editorial Board (PDF)')
    return people([('PELLA Daniel',f'{h[0]} · Košice, {c}'),('KUCHTA Milan',f'{h[1]} · Košice, {c}')])+\
      f'\n<h2>{h[2]}</h2>\n'+people([(n,t) for n,t in BOARD])+f'\n<h2>{h[3]}</h2>\n'+people(CONS)+\
      '\n'+P(a(U+'2022/09/Informacie-redakcnej-rady.pdf',h[4]))
sk['redakcna-rada']=board('sk'); en['redakcna-rada']=board('en')

sk['authorGuidelines']=P('Časopis Ateroskleróza uverejňuje vedecké články zo základného i aplikovaného výskumu zameraného na štúdium etiológie, patogenézy, kliniky a liečby aterosklerózy a tiež zo štúdia čo najširšieho spektra jej rizikových faktorov. Každý článok je recenzovaný.',
 'Vybrané práce sa uverejňujú dvojjazyčne (anglicky a slovensky, resp. česky). Autor sa zaväzuje odovzdaním rukopisu dodržať všetky podmienky pri uverejňovaní prác v časopise, tiež zodpovedá za eventuálne porušenie autorských práv. Za pôvodnosť a obsahovú správnosť zodpovedá autor.')+\
 '\n<h2>Titulný list</h2>\n'+UL('Názov článku','Priezvisko a meno autora, prípadne autorov','Pracovisko autorov')+\
 '\n<h2>Súhrn</h2>\n'+UL('Súhrn pôvodného článku, ktorý opisuje výsledky výskumu, sa člení na: Cieľ, Materiál a metodika, Výsledky, Diskusia, Záver, Kľúčové slová.',
  'Súhrn prehľadového článku sa člení na: Cieľ, Diskusia, Záver, Kľúčové slová.','Kľúčové slová sú v rozsahu max. 5 najvýstižnejších pojmov práce.','Súhrn má mať rozsah 10 – 16 riadkov.')+\
 '\n<h2>Literatúra</h2>\n'+UL('Citácie použitých zdrojov sa usporadúvajú podľa abecedy, podľa prvého písmena priezviska prvého autora, a očíslujú sa.','Odkazy v texte sa uvádzajú číslom citácie v hranatých zátvorkách – [1].',
  'Príklady uvádzania citácie z periodika a z monografie: Patagonas, J., P., et al.: Changes … J Clin Epid. 56, 2008, 134-40. Maršálek, L.: Vzdálená hybridizace. In: Hraška Š. et al.: Genetika rastlín. Bratislava, Príroda 1990, s. 171-178.',
  a(U+'2022/09/Spravna-prax-citovania.pdf','Správna prax citovania (PDF)'))+\
 '\n<h2>Rozsah a úprava rukopisu</h2>\n'+UL('Rozsah pôvodného článku je 8 – 12 strán; rozsah prehľadového článku je 12 – 16 strán.','Jedna normostrana textu má 30 – 32 riadkov, riadok obsahuje 60 znakov (vrátane medzier), riadkovanie 1,5, veľkosť písma 12, typ Times New Roman.',
  'Priložiť zoznam obrázkov, resp. tabuliek s poradovým číslom. Tabuľky uložiť na koniec textu článku a v texte označiť ich umiestnenie.',
  'Obrázok, graf, resp. tabuľku očíslovať, stručne nazvať a všetok obsah textu napísať len v anglickom jazyku. Pod obrázok napísať výstižný text len v anglickom jazyku, maximálne tri riadky, veľkosť písma 10, bold.',
  'Na konci článku umiestniť súhrn v anglickom jazyku (Summary), ktorý obsahuje: názov článku, mená všetkých autorov (príklad: Kuchta M., Petrášová D.), členenie podľa typu článku a kľúčové slová v anglickom jazyku.',
  'V závere uviesť meno, korešpondenčnú adresu a e-mailovú adresu prvého alebo korešpondujúceho autora.')+\
 '\n<h2>Upozornenia</h2>\n'+UL('V závere rukopisu uvedie autor/i, či majú alebo nemajú konflikt záujmov.','Nevyžiadané príspevky sa nevracajú.','Za pôvodnosť a obsahovú správnosť zodpovedajú autori.',
  'Redakcia si po konzultácii s jazykovedcom vyhradzuje právo na eventuálne štylistické úpravy uverejňovaných príspevkov.','Všetky práva vyhradené. Rozmnožovanie akýmkoľvek spôsobom je možné iba po predchádzajúcom súhlase zástupcu šéfredaktora. © UPJŠ LF Košice')
en['authorGuidelines']=P('Ateroskleróza publishes scientific articles from basic and applied research on the etiology, pathogenesis, clinical aspects and treatment of atherosclerosis, as well as on the widest possible range of its risk factors. Every article is peer reviewed.',
 'Selected papers are published bilingually (in English and Slovak or Czech). By submitting a manuscript, the author agrees to comply with all conditions for publication in the journal and is responsible for any infringement of copyright. The author is responsible for the originality and accuracy of the content.')+\
 '\n<h2>Title page</h2>\n'+UL('Title of the article','Surname and first name of the author or authors','Affiliation of the authors')+\
 '\n<h2>Abstract</h2>\n'+UL('The abstract of an original article describing research results is divided into: Aim, Material and methods, Results, Discussion, Conclusion, Keywords.',
  'The abstract of a review article is divided into: Aim, Discussion, Conclusion, Keywords.','Up to 5 keywords that best describe the paper.','The abstract should be 10 – 16 lines long.')+\
 '\n<h2>References</h2>\n'+UL('References are arranged alphabetically by the first letter of the surname of the first author and numbered.','References in the text are given by the reference number in square brackets – [1].',
  'Examples of a journal and a book reference: Patagonas, J., P., et al.: Changes … J Clin Epid. 56, 2008, 134-40. Maršálek, L.: Vzdálená hybridizace. In: Hraška Š. et al.: Genetika rastlín. Bratislava, Príroda 1990, s. 171-178.',
  a(U+'2022/09/Spravna-prax-citovania.pdf','Good citation practice (PDF, in Slovak)'))+\
 '\n<h2>Length and format of the manuscript</h2>\n'+UL('An original article is 8 – 12 pages long; a review article 12 – 16 pages.','A standard page has 30 – 32 lines of 60 characters (including spaces), line spacing 1.5, font size 12, Times New Roman.',
  'Attach a numbered list of figures and tables. Place tables at the end of the text and mark their position in the text.',
  'Number each figure, chart or table, give it a short title and write all its text in English only. Under a figure write a concise caption in English only, at most three lines, font size 10, bold.',
  'At the end of the article add an English summary (Summary) with the title, the names of all authors (e.g. Kuchta M., Petrášová D.), the structure according to the article type, and keywords in English.',
  'Finally, give the name, postal address and e-mail address of the first or corresponding author.')+\
 '\n<h2>Notes</h2>\n'+UL('At the end of the manuscript the authors state whether or not they have a conflict of interest.','Unsolicited manuscripts are not returned.','The authors are responsible for the originality and accuracy of the content.',
  'After consulting a linguist, the editorial office reserves the right to make stylistic changes to published papers.','All rights reserved. Reproduction in any form requires the prior consent of the Deputy Editor-in-Chief. © UPJŠ LF Košice')

CRIT=U+'2022/09/Kriteria-hodnotenia-clankov-pre-recenzentov.pdf'
sk['recenzne-konanie']='<h2>Pre autorov</h2>\n'+UL('Podmienkou zaradenia príspevku do recenzného konania je dodržanie formálnych požiadaviek kladených na príspevok uvedených v pokynoch pre autorov.',
 'Recenzné konanie je obojstranne anonymné.','Redakcia si vyhradzuje právo na základe posudkov rozhodnúť o publikovaní príspevku v časopise.',
 'Závery recenzných posudkov sú zaslané na e-mailovú adresu prvého autora spravidla do dvoch mesiacov.','Recenzent môže odporučiť doplnenie, prípadne prepracovanie príspevku podľa schválenej šablóny.',
 'V tomto prípade je autor vyzvaný, aby prepracoval príspevok, prípadne zdôvodnil neakceptovanie odporúčaní recenzenta, a to najneskôr do troch týždňov od zaslania záverov recenzných posudkov.',
 'Doplnené a prepracované časti autor vyznačí červenou farbou.','Redakcia si vyhradzuje právo na drobné formálne úpravy.','Finálnu verziu príspevku dostane autor na schválenie pred publikovaním vo formáte PDF.',
 'Odpoveď autora sa očakáva do piatich pracovných dní. V prípade, že sa autor redakcii neozve, príspevok bude publikovaný bez finálneho schválenia autorom.')+\
 '\n<h2>Pre recenzentov</h2>\n'+UL('Od recenzenta sa očakáva kvalifikované, kritické a nezaujaté hodnotenie vedeckej, odbornej a literárnej stránky práce.','Recenzia má byť objektívna, adresná a podložená faktami.',
 'Recenzent je viazaný voči iným stranám mlčanlivosťou (obsah posudzovanej práce, autori, obsah svojho posudku) s výnimkou príslušného autora, redakčných poradcov a vydavateľa.',
 'Recenzent by mal zvážiť prijatie konkrétneho posudku, ak nemá dostatok skúseností v danej oblasti alebo nemá dostatok času na kvalitné zhodnotenie práce.',
 'Recenzent musí zvážiť aj svoj prípadný konflikt záujmov alebo to, či môže byť vo svojom rozhodovaní ovplyvňovaný (spoluautorstvo, autori sú spolupracovníci a pod.).',
 'Recenzent posudzuje práce bez osobného zaujatia voči autorovi alebo inštitúcii, v ktorej pracuje.')+'\n'+P(a(CRIT,'Kritériá hodnotenia článkov pre recenzentov (PDF)'))
en['recenzne-konanie']='<h2>For authors</h2>\n'+UL('A paper enters peer review only if it meets the formal requirements set out in the author guidelines.',
 'The peer review is double-blind.','Based on the reviews, the editorial office decides whether the paper will be published in the journal.',
 'The conclusions of the reviews are sent to the e-mail address of the first author, usually within two months.','A reviewer may recommend that the paper be supplemented or revised according to the approved template.',
 'In that case the author is asked to revise the paper, or to explain why the reviewer\'s recommendations were not accepted, within three weeks of receiving the conclusions of the reviews.',
 'The author marks the added and revised parts in red.','The editorial office reserves the right to make minor formal changes.','Before publication, the author receives the final version of the paper in PDF for approval.',
 'The author is expected to reply within five working days. If the author does not reply, the paper will be published without the author\'s final approval.')+\
 '\n<h2>For reviewers</h2>\n'+UL('Reviewers are expected to give a qualified, critical and impartial assessment of the scientific, professional and literary quality of the paper.','The review should be objective, specific and based on facts.',
 'Reviewers keep confidential the content of the paper, its authors and their own review, except towards the author concerned, the editorial advisers and the publisher.',
 'Reviewers should consider declining a review if they lack sufficient experience in the field or time for a thorough assessment.',
 'Reviewers must also consider any conflict of interest or anything that could influence their decision (co-authorship, the authors being colleagues, etc.).',
 'Reviewers assess papers without personal bias against the author or the author\'s institution.')+'\n'+P(a(CRIT,'Criteria for the assessment of articles for reviewers (PDF, in Slovak)'))

sk['zasielanie-prispevku']=P('Práce sa zasielajú v elektronickej podobe cez '+a(FORM,'elektronický formulár pre registráciu príspevkov')+' na webovej stránke časopisu.',
 'Rukopis musí spĺňať formálne náležitosti uvedené v '+a('about/submissions','pokynoch pre autorov')+'. Každý príspevok prechádza obojstranne anonymným '+a('recenzne-konanie','recenzným konaním')+'.')+\
 '\n<h2>Akvizícia</h2>\n'+P('RNDr. Darina Petrášová, PhD.<br>'+mail(PET))
en['zasielanie-prispevku']=P('Papers are submitted electronically through the '+a(FORM,'online form for registering papers')+' on the journal website.',
 'The manuscript must meet the formal requirements set out in the '+a('about/submissions','author guidelines')+'. Every paper undergoes double-blind '+a('recenzne-konanie','peer review')+'.')+\
 '\n<h2>Acquisition</h2>\n'+P('RNDr. Darina Petrášová, PhD.<br>'+mail(PET))

sk['kontakty']='<h2>Redakcia</h2>\n'+P('Lekárska fakulta UPJŠ<br>Trieda SNP 1<br>040 11 Košice')+'\n<h2>Akvizícia</h2>\n'+P('RNDr. Darina Petrášová, PhD.<br>'+mail(PET))+\
 '\n<h2>Technická a grafická úprava</h2>\n'+P('Dagmar Smreková<br>'+mail(SMR))+'\n'+P('Objednávky a predplatné prijíma vydavateľstvo.','<a href="'+U+'2024/12/Tiraz-vpravo-dole.pdf">Tiráž (PDF)</a>')
en['kontakty']='<h2>Editorial office</h2>\n'+P('Faculty of Medicine, UPJŠ<br>Trieda SNP 1<br>040 11 Košice, Slovakia')+'\n<h2>Acquisition</h2>\n'+P('RNDr. Darina Petrášová, PhD.<br>'+mail(PET))+\
 '\n<h2>Technical and graphic editing</h2>\n'+P('Dagmar Smreková<br>'+mail(SMR))+'\n'+P('Orders and subscriptions are handled by the publisher.','<a href="'+U+'2024/12/Tiraz-vpravo-dole.pdf">Imprint (PDF, in Slovak)</a>')

titles={'redakcna-rada':('Redakčná rada','Editorial Board'),'recenzne-konanie':('Recenzné konanie','Peer Review'),
 'zasielanie-prispevku':('Zasielanie príspevku','Submission of Papers'),'kontakty':('Kontakty','Contact')}
json.dump({'sk':sk,'en':en,'titles':titles},open(__file__.replace('obsah.py','obsah.json'),'w'),ensure_ascii=False,indent=1)
print({k:(len(sk[k]),len(en[k])) for k in sk})
