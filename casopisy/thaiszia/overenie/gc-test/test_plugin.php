<?php
// Usage: php test_plugin.php <path to gcassTheme>
// Exercises GcassThemePlugin (reconstructed 1.3.0) with stubbed OJS classes and checks the values
// that the 1.3.0 templates need against behaviour observed on journals.upjs.sk (15 Dec 2026).
require __DIR__ . '/stubs.php';
$theme = $argv[1];
require $theme . '/ThaisziaThemePlugin.php';
use APP\plugins\themes\thaisziaTheme\ThaisziaThemePlugin as GcassThemePlugin;

$GLOBALS['T_PO'] = ['sk' => loadPo("$theme/locale/sk/locale.po"), 'en' => loadPo("$theme/locale/en/locale.po")];
$ctx = new TContext(['printIssn' => '1337-6748', 'onlineIssn' => '2454-0005', 'contactEmail' => 'geographia-cassoviensis@upjs.sk',
    'publisherInstitution' => 'Univerzita Pavla Jozefa Šafárika v Košiciach', 'mailingAddress' => "Ústav geografie\nJesenná 5", 'description' => '<p>x</p>']);
$GLOBALS['T_OPTIONS'] = ['gcHeaderBackground' => 'map'];

$fail = 0;
function check($label, $got, $want) { global $fail; $ok = $got === $want; if (!$ok) { $fail++; }
    printf("%s %-58s %s\n", $ok ? 'OK  ' : 'FAIL', $label, $ok ? '' : 'got ' . var_export($got, true) . ' want ' . var_export($want, true)); }

// Menu URLs as rendered on the live site (SK), and section-nav logic of gcSectionNav.tpl
$menu = ['about' => ['about', 'redakcna-rada', 'eticke-zasady', 'otvoreny-pristup', 'about/privacy', 'about/contact'],
         'instructions' => ['instructions', 'recenzne-konanie', 'about/submissions']];
function keyOf($url, $base) { $k = str_replace($base, '', $url); $k = preg_replace('#[?\#].*$#', '', $k); return preg_replace('#/+$#', '', $k); }

// Observed on the live site: page => [section heading key or null, sidebar shown]
$observed = [
    ['index', 'index', 'frontend/pages/indexJournal.tpl', null, false],
    ['about', 'index', 'frontend/pages/about.tpl', 'about', true],
    ['about', 'contact', 'frontend/pages/contact.tpl', 'about', true],
    ['about', 'privacy', 'frontend/pages/privacy.tpl', 'about', true],
    ['about', 'submissions', 'frontend/pages/submissions.tpl', 'instructions', true],
    ['eticke-zasady', 'index', 'frontend/pages/static.tpl', 'about', true],
    ['otvoreny-pristup', 'index', 'frontend/pages/static.tpl', 'about', true],
    ['recenzne-konanie', 'index', 'frontend/pages/static.tpl', 'instructions', true],
    ['instructions', 'index', 'frontend/pages/static.tpl', 'instructions', true],
    ['redakcna-rada', 'index', 'frontend/pages/static.tpl', null, false],
    ['issue', 'archive', 'frontend/pages/issueArchive.tpl', null, false],
    ['issue', 'current', 'frontend/pages/issue.tpl', null, false],
    ['search', 'search', 'frontend/pages/search.tpl', null, true],
];

foreach (['sk', 'en'] as $lang) {
    $GLOBALS['T_LOCALE'] = $lang === 'sk' ? 'sk' : 'en';
    foreach ($observed as [$page, $op, $tpl, $section, $sidebar]) {
        $GLOBALS['T_REQUEST'] = new TRequest($page, $op, $ctx);
        $plugin = new GcassThemePlugin();
        $plugin->init();
        $tm = new TTemplateManager();
        if ($tpl === 'frontend/pages/issueArchive.tpl') { continue; } // needs the OJS database
        $plugin->assignTemplateData('TemplateManager::display', [$tm, $tpl]);
        $v = $tm->vars;
        $base = $v['gcUrlBase'];
        $found = null;
        foreach ($menu as $parent => $kids) {
            foreach ($kids as $k) { if (keyOf($base . $k, $base) === $v['gcNavKey']) { $found = $parent; } }
        }
        $label = "$lang $page/$op";
        check("$label section menu", $v['isFullWidth'] ? null : $found, $section);
        check("$label sidebar", !$v['isFullWidth'] && $sidebar || ($v['isFullWidth'] && !$sidebar), true);
        if ($page === 'index') {
            check("$lang gcUrlBase", $base, "https://journals.upjs.sk/index.php/gcass/$lang/");
            check("$lang gcLang", $v['gcLang'], $lang);
            check("$lang gcScimagoId", $v['gcScimagoId'], '21100815425');
            check("$lang first fact = faculty", $v['gcJournalFacts'][0]['label'], 'plugins.themes.gcass.facts.faculty');
            $addr = array_values(array_filter($v['gcJournalFacts'], fn ($f) => $f['class'] === 'address'))[0]['value'];
            check("$lang address in page language", str_contains($addr, $lang === 'sk' ? 'Ústav geografie' : 'Institute of Geography'), true);
            check("$lang footer address = facts address", $v['gcMailingAddress'], $addr);
            check("$lang facts order", implode(',', array_column($v['gcJournalFacts'], 'class')), 'faculty,publisher,issn,issn,address,email');
        }
    }
}

// Every translate key used in the templates exists in both locales
$keys = [];
foreach (new RecursiveIteratorIterator(new RecursiveDirectoryIterator("$theme/templates")) as $f) {
    if (substr($f, -4) !== '.tpl') { continue; }
    preg_match_all('/key="(plugins\.themes\.gcass\.[A-Za-z0-9_.`$]+)"/', file_get_contents($f), $m);
    foreach ($m[1] as $k) { if (!str_contains($k, '`')) { $keys[$k] = 1; } }
}
foreach ([1, 2, 3, 4, 5] as $n) { foreach (['title', 'text'] as $t) { $keys["plugins.themes.gcass.home.step$n.$t"] = 1; } }
$missing = [];
foreach (array_keys($keys) as $k) { foreach (['sk', 'en'] as $l) { if (!isset($GLOBALS['T_PO'][$l][$k])) { $missing[] = "$l:$k"; } } }
check('translate keys in templates present in SK+EN (' . count($keys) . ')', $missing, []);

// Images referenced by templates exist
$imgs = [];
foreach (new RecursiveIteratorIterator(new RecursiveDirectoryIterator("$theme/templates")) as $f) {
    if (substr($f, -4) !== '.tpl') { continue; }
    preg_match_all('#images/(?:\{if[^}]*\})?([a-z0-9-]+\.png|[a-z0-9-]+\.jpg)#', file_get_contents($f), $m);
    preg_match_all('#(logo-[a-z]+-(?:sk|en)\.png)#', file_get_contents($f), $m2);
    foreach (array_merge($m[1], $m2[1]) as $i) { $imgs[$i] = 1; }
}
$missingImg = array_values(array_filter(array_keys($imgs), fn ($i) => !is_file("$theme/images/$i")));
check('images referenced by templates exist (' . count($imgs) . ')', $missingImg, []);

echo $fail ? "\n$fail check(s) failed\n" : "\nAll checks passed\n";
exit($fail ? 1 : 0);
