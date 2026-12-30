import re, pathlib
R = pathlib.Path('/home/claude/build2/thaisziaTheme')
def sub(path, old, new, count=1):
    p = R / path; s = p.read_text()
    if old not in s: raise SystemExit(f'NOT FOUND in {path}: {old[:70]}')
    s = s.replace(old, new) if count == 0 else s.replace(old, new, count)
    p.write_text(s)

# ---- PHP ----
php = 'ThaisziaThemePlugin.php'
s = (R/php).read_text()
s = s.replace('namespace APP\\plugins\\themes\\gcTheme;', 'namespace APP\\plugins\\themes\\thaisziaTheme;')
s = s.replace('class GcThemePlugin extends', 'class ThaisziaThemePlugin extends')
s = s.replace("__('plugins.themes.gcTheme.name')", "__('plugins.themes.thaiszia.name')")
s = s.replace("__('plugins.themes.gcTheme.description')", "__('plugins.themes.thaiszia.description')")
s = s.replace("public const FULL_WIDTH_PAGES = ['redakcna-rada', 'editorial-board'];",
              "public const FULL_WIDTH_PAGES = ['editorial-board', 'lajos-thaisz', 'subscription'];")
s = s.replace("public const SCIMAGO_ID = '21100815425';", "public const SCIMAGO_ID = '19600166213';")
a = s.index('    public const INDEXING = ['); b = s.index('    ];', a) + len('    ];')
s = s[:a] + """    public const INDEXING = [
        ['label' => 'Web of Science · BIOSIS', 'note' => 'Clarivate', 'noteKey' => '', 'highlight' => true,
            'url' => 'https://mjl.clarivate.com/search-results?issn=1210-0420'],
        ['label' => 'Scopus', 'note' => 'Elsevier · SJR', 'noteKey' => '', 'highlight' => false,
            'url' => 'https://www.scimagojr.com/journalsearch.php?q=19600166213&tip=sid'],
        ['label' => 'CAB International', 'note' => 'CAB Abstracts', 'noteKey' => '', 'highlight' => false,
            'url' => 'https://www.cabidigitallibrary.org/'],
        ['label' => 'Excerpta Botanica', 'note' => 'Kew Record', 'noteKey' => '', 'highlight' => false,
            'url' => 'https://www.kew.org/science/'],
    ];""" + s[b:]
# header comment
s = s.replace(' * Geographia Cassoviensis – child theme of the OJS Default theme (OJS 3.5).',
  ' * Thaiszia – Journal of Botany – child theme of the OJS Default theme (OJS 3.5).\n *\n * 2.0.0 (2026-12-30): rebuilt on the GC theme (gcTheme 1.3.1) – same templates and layout as\n * Geographia Cassoviensis, Thaiszia graphics (green + gold, Crimson Text + Inter, herbarium motifs).\n * The GC journal style sheet is shipped with the theme (styles/gc-base.css) plus styles/thaiszia.css.')
s = s.replace("        $this->addStyle('gcass-fonts', 'styles/fonts.css');",
  "        $this->addStyle('gcass-fonts', 'styles/fonts.css');\n        // 2.0.0: GC layout (journal style sheet of GC) + Thaiszia skin, both shipped with the theme\n        $this->addStyle('thaiszia-base', 'styles/gc-base.css');\n        $this->addStyle('thaiszia-skin', 'styles/thaiszia.css');")
(R/php).write_text(s)
(R/'index.php').write_text("<?php\n\n/**\n * @file plugins/themes/thaisziaTheme/index.php\n *\n * Thaiszia – Journal of Botany child theme (parent: Default theme).\n */\n\nreturn new \\APP\\plugins\\themes\\thaisziaTheme\\ThaisziaThemePlugin();\n")
v = (R/'version.xml').read_text()
v = v.replace('plugins/themes/gcTheme/version.xml','plugins/themes/thaisziaTheme/version.xml').replace('Geographia Cassoviensis','Thaiszia – Journal of Botany').replace('<application>gcTheme</application>','<application>thaisziaTheme</application>').replace('<release>1.3.1.0</release>','<release>2.0.0.0</release>').replace('<date>2026-12-15</date>','<date>2026-12-30</date>').replace('<class>GcThemePlugin</class>','<class>ThaisziaThemePlugin</class>')
(R/'version.xml').write_text(v)

# ---- templates ----
F = 'templates/frontend/components/footer.tpl'
sub(F, """				<a class="gc-footer-logo gc-footer-logo--faculty" href="https://www.upjs.sk/prirodovedecka-fakulta/"><img src="{$gcThemeUrl}/images/{if $gcLang == 'en'}logo-prif-en.png{else}logo-prif-sk.png{/if}" alt="{translate|escape key="plugins.themes.gcass.facts.facultyValue"}" width="216" height="46"></a>
""", "")
sub(F, """				<li><a href="{url page="redakcna-rada"}">{translate key="plugins.themes.gcass.footer.board"}</a></li>
				<li><a href="{url page="eticke-zasady"}">{translate key="plugins.themes.gcass.footer.ethics"}</a></li>
				<li><a href="{url page="otvoreny-pristup"}">{translate key="plugins.themes.gcass.footer.openAccess"}</a></li>
""", """				<li><a href="{url page="editorial-board"}">{translate key="plugins.themes.gcass.footer.board"}</a></li>
				<li><a href="{url page="lajos-thaisz"}">Lajos Thaisz</a></li>
				<li><a href="{url page="subscription"}">{translate key="plugins.themes.gcass.footer.subscription"}</a></li>
""")
sub(F, """				<li><a href="{url page="instructions"}">{translate key="plugins.themes.gcass.home.guidelines"}</a></li>
				<li><a href="{url page="recenzne-konanie"}">{translate key="plugins.themes.gcass.footer.review"}</a></li>
				<li><a href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.submit"}</a></li>
""", """				<li><a href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.home.guidelines"}</a></li>
				<li><a href="{url page="about" op="editorialPolicies"}">{translate key="plugins.themes.gcass.footer.review"}</a></li>
""")
I = 'templates/frontend/pages/indexJournal.tpl'
sub(I, '{url page="instructions"}', '{url page="about" op="submissions"}')
sub(I, '{url page="otvoreny-pristup"}', '{url page="about"}')
S = 'templates/frontend/pages/submissions.tpl'
s = (R/S).read_text()
s = s.replace('{url page="instructions"}','{url page="about" op="submissions"}').replace('{url page="otvoreny-pristup"}','{url page="about"}').replace('{url page="redakcna-rada"}','{url page="editorial-board"}').replace('{url page="eticke-zasady"}','{url page="about"}').replace('{url page="recenzne-konanie"}','{url page="about"}')
(R/S).write_text(s)
# file header comments
for p in R.rglob('*.tpl'):
    t = p.read_text(); t2 = t.replace('plugins/themes/gcassTheme/','plugins/themes/thaisziaTheme/').replace('Geographia Cassoviensis –','Thaiszia –')
    if t2 != t: p.write_text(t2)

# ---- locale ----
L = {
 'sk': {
  'plugins.themes.gcass.name': 'Thaiszia – Journal of Botany',
  'plugins.themes.gcass.description': 'Odvodená téma (Predvolená téma) pre časopis Thaiszia – Journal of Botany.',
  'plugins.themes.gcass.subtitle': 'Journal of Botany',
  'plugins.themes.gcass.hero.kicker': 'Recenzovaný botanický časopis Botanickej záhrady UPJŠ · od roku 1991',
  'plugins.themes.gcass.home.aboutFallback': 'Thaiszia – Journal of Botany je medzinárodný recenzovaný botanický časopis, ktorý od roku 1991 vydáva Botanická záhrada Univerzity Pavla Jozefa Šafárika v Košiciach.',
  'plugins.themes.gcass.home.periodicity': '2× ročne – jún a december',
  'plugins.themes.gcass.footer.about': 'Medzinárodný recenzovaný botanický časopis Botanickej záhrady Univerzity Pavla Jozefa Šafárika v Košiciach. Vychádza od roku 1991.',
  'plugins.themes.gcass.footer.faculty': 'Botanická záhrada',
  'plugins.themes.gcass.facts.faculty': 'Vydáva',
  'plugins.themes.gcass.facts.facultyValue': 'Botanická záhrada Univerzity Pavla Jozefa Šafárika v Košiciach',
  'plugins.themes.gcass.address': 'Thaiszia – Journal of Botany\\nBotanická záhrada UPJŠ\\nMánesova 23\\n043 52 Košice\\nSlovensko',
  'plugins.themes.gcass.footer.review': 'Redakčná politika a recenzie',
  'plugins.themes.gcTheme.name': 'Thaiszia',
  'plugins.themes.gcTheme.description': 'Thaiszia – Journal of Botany: odvodená téma postavená na téme GC (rovnaké rozloženie), grafika Thaiszie.',
 },
 'en': {
  'plugins.themes.gcass.name': 'Thaiszia – Journal of Botany',
  'plugins.themes.gcass.description': 'Child theme (Default theme) of Thaiszia – Journal of Botany.',
  'plugins.themes.gcass.subtitle': 'Journal of Botany',
  'plugins.themes.gcass.hero.kicker': 'Peer-reviewed journal of the Botanical Garden, UPJŠ · since 1991',
  'plugins.themes.gcass.home.aboutFallback': 'Thaiszia – Journal of Botany is an international peer-reviewed journal of botany published since 1991 by the Botanical Garden of Pavol Jozef Šafárik University in Košice.',
  'plugins.themes.gcass.home.periodicity': '2 issues per year – June and December',
  'plugins.themes.gcass.footer.about': 'International peer-reviewed journal of botany of the Botanical Garden, Pavol Jozef Šafárik University in Košice. Published since 1991.',
  'plugins.themes.gcass.footer.faculty': 'Botanical Garden',
  'plugins.themes.gcass.facts.faculty': 'Published by',
  'plugins.themes.gcass.facts.facultyValue': 'Botanical Garden, Pavol Jozef Šafárik University in Košice',
  'plugins.themes.gcass.address': 'Thaiszia – Journal of Botany\\nBotanical Garden, P. J. Šafárik University\\nMánesova 23\\n043 52 Košice\\nSlovakia',
  'plugins.themes.gcass.footer.review': 'Editorial policy and peer review',
  'plugins.themes.gcTheme.name': 'Thaiszia',
  'plugins.themes.gcTheme.description': 'Thaiszia – Journal of Botany: child theme built on the GC theme (same layout), Thaiszia graphics.',
 }}
ADD = {'sk': {'plugins.themes.gcass.footer.subscription': 'Predplatné a výmena',
              'plugins.themes.thaiszia.name': 'Thaiszia',
              'plugins.themes.thaiszia.description': 'Thaiszia – Journal of Botany: odvodená téma s rozložením ako Geographia Cassoviensis (téma GC) a grafikou herbárového hárku (zelená, zlatá).'},
       'en': {'plugins.themes.gcass.footer.subscription': 'Subscription and exchange',
              'plugins.themes.thaiszia.name': 'Thaiszia',
              'plugins.themes.thaiszia.description': 'Thaiszia – Journal of Botany: child theme with the Geographia Cassoviensis (GC theme) layout and herbarium-sheet graphics (green, gold).'}}
for lang in ('sk','en'):
    p = R/f'locale/{lang}/locale.po'; s = p.read_text()
    for k, v in L[lang].items():
        pat = re.compile(r'(msgid "' + re.escape(k) + r'"\nmsgstr )"(?:[^"\\]|\\.)*"')
        if not pat.search(s): raise SystemExit(f'missing key {k} {lang}')
        s = pat.sub(lambda m: m.group(1) + '"' + v + '"', s, count=1)
    s = s.replace('Geographia Cassoviensis', 'Thaiszia – Journal of Botany')
    for k, v in ADD[lang].items():
        s += f'\nmsgid "{k}"\nmsgstr "{v}"\n'
    p.write_text(s)
print('ok')
