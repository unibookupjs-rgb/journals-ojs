<?php
// Minimal stand-ins for the OJS 3.5 classes used by GcassThemePlugin (test only).

namespace PKP\plugins {
    class Hook { const CONTINUE = false; public static $hooks = []; public static function add($n, $cb) { self::$hooks[$n][] = $cb; } }
    class ThemePlugin {
        public $options = []; public $styles = []; public $scripts = []; public $parent;
        public function setParent($p) { $this->parent = $p; }
        public function addOption($n, $t, $a) { $this->options[$n] = $a; }
        public function addStyle($n, $s, $a = []) { $this->styles[$n] = $s; }
        public function addScript($n, $s, $a = []) { $this->scripts[$n] = $s; }
        public function getOption($n) { return $GLOBALS['T_OPTIONS'][$n] ?? ($this->options[$n]['default'] ?? null); }
        public function getLocalizedOption($n) { $v = $this->getOption($n); if (!is_array($v)) { throw new \TypeError('getBestLocalizedData(): Argument #1 must be of type array'); } return $v[$GLOBALS['T_LOCALE'] ?? 'en'] ?? reset($v); } // like OJS 3.5
        public function getPluginPath() { return 'plugins/themes/thaisziaTheme'; }
    }
}
namespace PKP\facades { class Locale { public static function getLocale() { return $GLOBALS['T_LOCALE']; } public static function getLocales() { return []; } public static function getFormattedDisplayNames($a, $b = null, $c = null) { return ['sk' => 'Slovenčina', 'en' => 'English']; } public static function getSubmissionLocaleDisplayNames($l) { return []; } } }
namespace PKP\i18n { class LocaleMetadata { const LANGUAGE_LOCALE_ONLY = 1; } }
namespace PKP\controlledVocab { class ControlledVocab {} }
namespace PKP\submission { class PKPSubmission { const STATUS_PUBLISHED = 3; } }
namespace Illuminate\Support\Facades { class DB {} }
namespace APP\issue { class Collector {} }
namespace APP\facades { class Repo {} }
namespace APP\file { class PublicFileManager { public function getContextFilesPath($id) { return 'public/journals/' . $id; } } }
namespace APP\core {
    class Application {
        const ROUTE_PAGE = 'page';
        public static function get() { return new self(); }
        public function getRequest() { return $GLOBALS['T_REQUEST']; }
    }
}
namespace {
    function __($key, $params = []) {
        $po = $GLOBALS['T_PO'][substr($GLOBALS['T_LOCALE'], 0, 2)] ?? [];
        return $po[$key] ?? '##' . $key . '##';
    }
    function loadPo($file) {
        $out = []; $t = file_get_contents($file);
        preg_match_all('/^msgid "(.*)"\nmsgstr ((?:".*"\n?)+)/m', $t, $m, PREG_SET_ORDER);
        foreach ($m as $x) {
            preg_match_all('/"(.*)"/', $x[2], $parts);
            $out[stripcslashes($x[1])] = stripcslashes(implode('', $parts[1]));
        }
        return $out;
    }
    class TContext {
        public $data;
        public function __construct($d) { $this->data = $d; }
        public function getData($k) { return $this->data[$k] ?? null; }
        public function getLocalizedData($k) { return $this->data[$k] ?? null; }
        public function getPath() { return 'gcass'; }
        public function getId() { return 2; }
        public function getSupportedLocales() { return ['sk', 'en']; }
    }
    class TDispatcher {
        public function url($request, $shortcut, $ctx = null, $page = null, $op = null) {
            return 'https://journals.upjs.sk/index.php/' . $ctx . '/' . substr($GLOBALS['T_LOCALE'], 0, 2) . '/' . $page . ($op ? '/' . $op : '');
        }
    }
    class TRequest {
        public $page; public $op; public $ctx;
        public function __construct($page, $op, $ctx) { $this->page = $page; $this->op = $op; $this->ctx = $ctx; }
        public function getContext() { return $this->ctx; }
        public function getRequestedPage() { return $this->page; }
        public function getRequestedOp() { return $this->op; }
        public function getBaseUrl() { return 'https://journals.upjs.sk'; }
        public function getDispatcher() { return new TDispatcher(); }
        public function getUserVar($k) { return null; }
    }
    class TTemplateManager {
        public $vars = [];
        public function assign($k, $v = null) { if (is_array($k)) { $this->vars = array_merge($this->vars, $k); } else { $this->vars[$k] = $v; } }
        public function getTemplateVars($k = null) { return $k === null ? $this->vars : ($this->vars[$k] ?? null); }
    }
}
