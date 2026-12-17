<?php
// Usage: php test_plugin.php <path to thaisziaTheme>
// Exercises ThaisziaThemePlugin with stubbed OJS classes (stubs.php from the GC theme tests).
require __DIR__ . '/stubs.php';
$theme = $argv[1];
require $theme . '/ThaisziaThemePlugin.php';
use APP\plugins\themes\thaisziaTheme\ThaisziaThemePlugin;

$GLOBALS['T_PO'] = ['sk' => loadPo("$theme/locale/sk/locale.po"), 'en' => loadPo("$theme/locale/en/locale.po")];
$fail = 0;
function check($label, $got, $want) { global $fail; $ok = $got === $want; if (!$ok) { $fail++; }
    printf("%s %-50s %s\n", $ok ? 'OK  ' : 'FAIL', $label, $ok ? '' : 'got ' . var_export($got, true) . ' want ' . var_export($want, true)); }

class TPub { function __construct(public $t, public $a, public $p) {} function getLocalizedTitle($l = null, $f = 'text') { return $this->t; } function getShortAuthorString() { return $this->a; } function getData($k) { return $k === 'pages' ? $this->p : null; } }
class TArt { function __construct(public $pub) {} function getCurrentPublication() { return $this->pub; } }
class TIssue { function getVolume() { return 36; } }

$ctx = new TContext(['printIssn' => '1210-0420', 'onlineIssn' => '2644-5441', 'doiPrefix' => '10.33542', 'contactEmail' => 'thaiszia@upjs.sk',
    'licenseUrl' => 'https://creativecommons.org/licenses/by/4.0/', 'description' => '<p>Scope</p>']);
foreach (['sk', 'en'] as $lang) {
    $GLOBALS['T_LOCALE'] = $lang;
    $GLOBALS['T_OPTIONS'] = [];
    $GLOBALS['T_REQUEST'] = new TRequest('index', 'index', $ctx);
    $p = new ThaisziaThemePlugin(); $p->init();
    $tm = new TTemplateManager();
    $tm->assign('issue', new TIssue());
    $tm->assign('publishedSubmissions', [
        ['title' => 'Articles', 'articles' => [new TArt(new TPub('Chorology of <i>Cryptogramma crispa</i><script>x</script>', 'Turis and Valachovič', '102–120')), new TArt(new TPub('B', 'X', ''))]],
        ['title' => 'Floristic records', 'articles' => [new TArt(new TPub('C', 'Y', ''))]],
    ]);
    $p->assignTemplateData('TemplateManager::display', [$tm, 'frontend/pages/indexJournal.tpl']);
    $v = $tm->vars;
    check("$lang licence", $v['thzLicence'], 'CC BY 4.0');
    check("$lang home flag", $v['thzIsHome'], true);
    check("$lang article count", $v['thzArticleCount'], 3);
    check("$lang volume", $v['thzVolume'], 36);
    check("$lang first year default", $v['thzFirstYear'], '1991');
    check("$lang featured title (tags stripped except <i>)", $v['thzFeatured']['title'], 'Chorology of <i>Cryptogramma crispa</i>x');
    check("$lang featured pages", $v['thzFeatured']['pages'], '102–120');
    check("$lang indexing default", count($v['thzIndexing']), 5);
    check("$lang scope title from locale", str_contains($v['thzScopeTitle'], '<i>'), true);
    check("$lang theme url", $v['thzThemeUrl'], 'https://journals.upjs.sk/plugins/themes/thaisziaTheme');
    // other page: no home data
    $tm2 = new TTemplateManager(); $GLOBALS['T_REQUEST'] = new TRequest('about', 'index', $ctx);
    $p->assignTemplateData('TemplateManager::display', [$tm2, 'frontend/pages/about.tpl']);
    check("$lang about: not home", $tm2->vars['thzIsHome'], false);
    check("$lang about: no featured", isset($tm2->vars['thzFeatured']), false);
}
$GLOBALS['T_OPTIONS'] = ['thzIndexing' => ' A , ,B ', 'thzFirstYear' => 'abc'];
$p = new ThaisziaThemePlugin();
check('indexing option parsed', $p->getIndexing(), ['A', 'B']);
check('invalid first year falls back', $p->getFirstYear(), '1991');
check('licence by-nc-nd', $p->getLicenceLabel('https://creativecommons.org/licenses/by-nc-nd/4.0/deed.sk'), 'CC BY-NC-ND 4.0');
check('licence none', $p->getLicenceLabel(''), '');
echo $fail ? "\n$fail FAILED\n" : "\nALL OK\n";
exit($fail ? 1 : 0);
