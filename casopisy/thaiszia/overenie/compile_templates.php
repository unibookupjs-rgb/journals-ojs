<?php
// Usage: php compile_templates.php <smarty4 libs dir> <theme dir>
// Compiles every theme template with Smarty 4 (as in OJS 3.5) using dummy OJS tags, to catch syntax errors.
require $argv[1] . '/bootstrap.php';
$s = new Smarty();
$s->setCompileDir(sys_get_temp_dir() . '/thz_c'); $s->setCacheDir(sys_get_temp_dir() . '/thz_cache');
$dummy = function () { return ''; };
foreach (['url', 'translate', 'load_menu', 'call_hook', 'load_script', 'load_header', 'load_stylesheet'] as $f) { $s->registerPlugin('function', $f, $dummy); }
foreach (['strip_unsafe_html', 'escape', 'to_array'] as $m) { $s->registerPlugin('modifier', $m, fn ($v) => $v); }
$fail = 0;
$it = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($argv[2] . '/templates'));
foreach ($it as $f) {
    if (substr($f, -4) !== '.tpl') { continue; }
    try { $t = $s->createTemplate((string) $f); $t->compileTemplateSource(); echo "OK   $f\n"; }
    catch (Throwable $e) { $fail++; echo "FAIL $f: " . $e->getMessage() . "\n"; }
}
exit($fail ? 1 : 0);
