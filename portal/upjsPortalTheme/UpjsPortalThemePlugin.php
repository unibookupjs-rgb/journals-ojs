<?php

/**
 * @file plugins/themes/upjsPortalTheme/UpjsPortalThemePlugin.php
 *
 * Portál vedeckých časopisov UPJŠ – theme for the OJS 3.5 site (portal) pages,
 * child of the OJS Default theme.
 *
 * Activate it for the whole installation: Administration > Site Settings > Appearance > Theme.
 * Journals keep their own themes (e.g. gcassTheme, sicTheme).
 *
 * What the theme adds on the portal home page (frontend/pages/indexSite.tpl):
 *  - gold top bar, white navigation bar with the university logo, photo banner with site-wide search
 *  - strip of features and the three most recently published issues
 *  - journal list A–Z (letter groups + letter bar) or grouped by field ("odbory"), filter by field
 *  - journal cards: colour stripe from the FACULTY that publishes the journal (or the portal accent),
 *    thumbnail, field · faculty · ISSN, name, name in the other language, short description,
 *    current issue, archive, author guidelines
 *
 * Faculties, fields and the journal → faculty/field assignment are plain-text theme options,
 * so nothing has to be changed in the journals themselves.
 */

namespace APP\plugins\themes\upjsPortalTheme;

use APP\core\Application;
use APP\facades\Repo;
use APP\file\PublicFileManager;
use PKP\facades\Locale;
use PKP\i18n\LocaleMetadata;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class UpjsPortalThemePlugin extends ThemePlugin
{
    public const DEFAULT_ACCENT = '#0D3A7C';
    public const DEFAULT_GOLD = '#bc9937';

    /** Number of issues in the "Latest issues" strip */
    public const LATEST_ISSUES = 3;

    /** Letters of the A–Z bar (Slovak alphabet order without Q, W, X, Y – added automatically when used) */
    public const LETTERS = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'R', 'S', 'T', 'U', 'V', 'Z'];

    public function init()
    {
        $this->setParent('defaultthemeplugin');

        // Options of the Default theme that have no effect on this layout
        foreach (['useHomepageImageAsHeader', 'showDescriptionInJournalIndex'] as $unused) {
            $this->removeOption($unused);
        }

        /* ---- Colours ---- */
        $this->addOption('upAccentColour', 'FieldColor', [
            'label' => __('plugins.themes.upjsPortal.option.accent.label'),
            'description' => __('plugins.themes.upjsPortal.option.accent.description'),
            'default' => self::DEFAULT_ACCENT,
        ]);
        $this->addOption('upGoldColour', 'FieldColor', [
            'label' => __('plugins.themes.upjsPortal.option.gold.label'),
            'description' => __('plugins.themes.upjsPortal.option.gold.description'),
            'default' => self::DEFAULT_GOLD,
        ]);

        /* ---- Header and banner texts (multilingual; empty = built-in text) ---- */
        foreach (['upTopbarText' => 'topbar', 'upPortalName' => 'portalName', 'upEyebrow' => 'eyebrow', 'upHeroTitle' => 'heroTitle',
            'upHeroSubtitle' => 'heroSubtitle', 'upHeroTagline' => 'heroTagline', 'upMotto' => 'motto'] as $option => $key) {
            $this->addOption($option, 'FieldText', [
                'label' => __('plugins.themes.upjsPortal.option.' . $key . '.label'),
                'description' => __('plugins.themes.upjsPortal.option.' . $key . '.description'),
                'isMultilingual' => true,
            ]);
        }
        $this->addOption('upBanner', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.upjsPortal.option.banner.label'),
            'description' => __('plugins.themes.upjsPortal.option.banner.description'),
            'options' => [
                ['value' => 'photo', 'label' => __('plugins.themes.upjsPortal.option.banner.photo')],
                ['value' => 'homepage', 'label' => __('plugins.themes.upjsPortal.option.banner.homepage')],
                ['value' => 'plain', 'label' => __('plugins.themes.upjsPortal.option.banner.plain')],
            ],
            'default' => 'photo',
        ]);
        $this->addOption('upFeatures', 'FieldTextarea', [
            'label' => __('plugins.themes.upjsPortal.option.features.label'),
            'description' => __('plugins.themes.upjsPortal.option.features.description'),
            'isMultilingual' => true,
            'size' => 'small',
        ]);

        /* ---- Journal assignment: faculties, fields, journals ---- */
        $this->addOption('upFaculties', 'FieldTextarea', [
            'label' => __('plugins.themes.upjsPortal.option.faculties.label'),
            'description' => __('plugins.themes.upjsPortal.option.faculties.description'),
            'default' => $this->defaultFaculties(),
        ]);
        $this->addOption('upFields', 'FieldTextarea', [
            'label' => __('plugins.themes.upjsPortal.option.fields.label'),
            'description' => __('plugins.themes.upjsPortal.option.fields.description'),
            'default' => "geo | Geografia a geovedy | Geography and Earth Sciences\npravo | Právo | Law",
        ]);
        $this->addOption('upJournals', 'FieldTextarea', [
            'label' => __('plugins.themes.upjsPortal.option.journals.label'),
            'description' => __('plugins.themes.upjsPortal.option.journals.description'),
            'default' => "gcass | PF | geo\nsic | PravF | pravo",
        ]);

        /* ---- Sidebar boxes (rich text, multilingual; empty = built-in text) ---- */
        foreach (['upBoxAuthors' => 'boxAuthors', 'upBoxOpen' => 'boxOpen'] as $option => $key) {
            $this->addOption($option, 'FieldRichTextarea', [
                'label' => __('plugins.themes.upjsPortal.option.' . $key . '.label'),
                'description' => __('plugins.themes.upjsPortal.option.' . $key . '.description'),
                'isMultilingual' => true,
                'toolbar' => 'bold italic | link | bullist',
                'plugins' => ['link', 'lists'],
                'size' => 'small',
            ]);
        }

        $this->addStyle('upjs-fonts', 'styles/fonts.css');
        $this->addStyle('upjs-portal', 'styles/portal.css');
        $this->addScript('upjs-portal', 'js/portal.js');

        // Colours and banner image as CSS custom properties
        $this->addStyle('upjs-portal-vars', $this->getCssVariables(), ['inline' => true]);

        Hook::add('TemplateManager::display', $this->assignTemplateData(...));
    }

    public function getDisplayName()
    {
        return __('plugins.themes.upjsPortal.name');
    }

    public function getDescription()
    {
        return __('plugins.themes.upjsPortal.description');
    }

    /**
     * @param string $hookName
     * @param array $args [TemplateManager, string template, ?string output]
     */
    public function assignTemplateData($hookName, $args)
    {
        $templateMgr = $args[0];
        $template = $args[1];

        if (!is_string($template) || !str_starts_with($template, 'frontend/')) {
            return Hook::CONTINUE;
        }

        $request = Application::get()->getRequest();
        $context = $request->getContext();

        $logo = $templateMgr->getTemplateVars('displayPageHeaderLogo');
        $hasLogo = is_array($logo) && !empty($logo['uploadName']);

        $templateMgr->assign([
            'upTopbarText' => $this->text('upTopbarText', 'topbar'),
            'upPortalName' => $this->text('upPortalName', 'portalName'),
            'upLanguages' => $this->getLanguages($context),
            'upHasLogo' => $hasLogo,
            'upDefaultLogoUrl' => $request->getBaseUrl() . '/' . $this->getPluginPath() . '/images/logo-upjs.png',
            'upYear' => date('Y'),
        ]);

        if ($template === 'frontend/pages/indexSite.tpl') {
            $templateMgr->assign('isFullWidth', true);
            $templateMgr->assign($this->getPortalData($templateMgr, $request));
        }

        return Hook::CONTINUE;
    }

    /**
     * Everything the portal home page needs.
     */
    public function getPortalData($templateMgr, $request): array
    {
        $locale = Locale::getLocale();
        $isEnglish = str_starts_with($locale, 'en');

        $faculties = $this->getFaculties($isEnglish);
        $fields = $this->getFields($isEnglish);
        $assignment = $this->getJournalAssignment();
        $accent = $this->getColour('upAccentColour', self::DEFAULT_ACCENT);

        $site = $request->getSite();
        $siteLocales = $site ? (array) $site->getSupportedLocales() : [];
        $otherLocale = '';
        foreach ($siteLocales as $l) {
            if ($l !== $locale) {
                $otherLocale = $l;
                break;
            }
        }

        $journals = [];
        $latest = [];
        foreach ((array) $templateMgr->getTemplateVars('journals') as $journal) {
            $item = $this->getJournalItem($journal, $request, $faculties, $fields, $assignment, $accent, $otherLocale);
            $journals[] = $item;
            if ($item['issue'] && $item['issue']['datePublished']) {
                $latest[] = $item;
            }
        }

        // A–Z order (Slovak collation when the intl extension is available)
        $collator = class_exists('\Collator') ? new \Collator($isEnglish ? 'en_US' : 'sk_SK') : null;
        usort($journals, fn ($a, $b) => $collator ? $collator->compare($a['name'], $b['name']) : strcasecmp($a['sortName'], $b['sortName']));

        // Latest issues across the portal
        usort($latest, fn ($a, $b) => strcmp((string) $b['issue']['datePublished'], (string) $a['issue']['datePublished']));
        $latest = array_slice($latest, 0, self::LATEST_ISSUES);

        // Field counts (sidebar) – fields without journals are hidden
        $fieldCounts = [];
        $unassigned = 0;
        foreach ($journals as $j) {
            if (!$j['fields']) {
                $unassigned++;
            }
            foreach ($j['fields'] as $f) {
                $fieldCounts[$f['code']] = ($fieldCounts[$f['code']] ?? 0) + 1;
            }
        }
        $fieldList = [];
        foreach ($fields as $code => $f) {
            if (!empty($fieldCounts[$code])) {
                $fieldList[] = ['code' => $code, 'name' => $f['name'], 'count' => $fieldCounts[$code]];
            }
        }
        if ($collator) {
            usort($fieldList, fn ($a, $b) => $collator->compare($a['name'], $b['name']));
        }
        if ($unassigned && $fieldList) {
            $fieldList[] = ['code' => 'ostatne', 'name' => __('plugins.themes.upjsPortal.fields.other'), 'count' => $unassigned];
        }

        // Request: view (az|odbory) and field filter
        $view = $request->getUserVar('view') === 'odbory' ? 'odbory' : 'az';
        $filter = (string) $request->getUserVar('odbor');
        if ($filter !== '' && !in_array($filter, array_column($fieldList, 'code'), true)) {
            $filter = '';
        }
        $shown = array_values(array_filter($journals, function ($j) use ($filter) {
            if ($filter === '') {
                return true;
            }
            if ($filter === 'ostatne') {
                return !$j['fields'];
            }
            return in_array($filter, array_column($j['fields'], 'code'), true);
        }));

        // Groups: letters (A–Z) or fields
        $groups = [];
        if ($view === 'odbory') {
            foreach ($fieldList as $f) {
                if ($filter !== '' && $filter !== $f['code']) {
                    continue;
                }
                $members = array_values(array_filter($shown, fn ($j) => $f['code'] === 'ostatne' ? !$j['fields'] : in_array($f['code'], array_column($j['fields'], 'code'), true)));
                if ($members) {
                    $groups[] = ['id' => 'up-odbor-' . $f['code'], 'title' => $f['name'], 'journals' => $members, 'count' => count($members)];
                }
            }
            if (!$fieldList && $shown) {
                $groups[] = ['id' => 'up-odbor-vsetky', 'title' => __('plugins.themes.upjsPortal.journals.all'), 'journals' => $shown, 'count' => count($shown)];
            }
        } else {
            foreach ($shown as $j) {
                $groups[$j['letter']] ??= ['id' => 'up-letter-' . ($j['letter'] === '#' ? 'other' : $j['letter']), 'title' => $j['letter'], 'journals' => []];
                $groups[$j['letter']]['journals'][] = $j;
            }
            $groups = array_values($groups);
        }

        $letters = self::LETTERS;
        $used = array_unique(array_column($shown, 'letter'));
        foreach ($used as $l) {
            if (!in_array($l, $letters, true)) {
                $letters[] = $l;
            }
        }
        $letterBar = array_map(fn ($l) => ['letter' => $l, 'id' => 'up-letter-' . ($l === '#' ? 'other' : $l), 'used' => in_array($l, $used, true)], $letters);

        $filterName = '';
        foreach ($fieldList as $f) {
            if ($f['code'] === $filter) {
                $filterName = $f['name'];
            }
        }

        return [
            'upBannerMode' => $this->getBannerMode($request),
            'upEyebrow' => $this->text('upEyebrow', 'eyebrow'),
            'upHeroTitle' => $this->text('upHeroTitle', 'heroTitle'),
            'upHeroSubtitle' => $this->text('upHeroSubtitle', 'heroSubtitle'),
            'upHeroTagline' => $this->text('upHeroTagline', 'heroTagline'),
            'upMotto' => $this->splitList($this->text('upMotto', 'motto')),
            'upFeatures' => $this->getFeatures(),
            'upBoxAuthors' => $this->richText('upBoxAuthors', 'boxAuthors'),
            'upBoxOpen' => $this->richText('upBoxOpen', 'boxOpen'),
            'upLatest' => $latest,
            'upJournalCount' => count($journals),
            'upShownCount' => count($shown),
            'upFieldList' => $fieldList,
            'upView' => $view,
            'upFilter' => $filter,
            'upFilterName' => $filterName,
            'upGroups' => $groups,
            'upLetterBar' => $letterBar,
        ];
    }

    /**
     * One journal card.
     */
    public function getJournalItem($journal, $request, array $faculties, array $fields, array $assignment, string $accent, string $otherLocale): array
    {
        $path = (string) $journal->getPath();
        $name = trim((string) $journal->getLocalizedName());
        $assigned = $assignment[$path] ?? ['faculty' => '', 'fields' => []];
        $faculty = $faculties[$assigned['faculty']] ?? null;

        $journalFields = [];
        foreach ($assigned['fields'] as $code) {
            if (isset($fields[$code])) {
                $journalFields[] = ['code' => $code, 'name' => $fields[$code]['name']];
            }
        }

        // Name in the other portal language (shown in italics when it differs)
        $otherName = $otherLocale !== '' ? trim((string) $journal->getName($otherLocale)) : '';
        if ($otherName === $name) {
            $otherName = '';
        }

        $publicFiles = $request->getBaseUrl() . '/' . (new PublicFileManager())->getContextFilesPath($journal->getId()) . '/';
        $thumb = $journal->getLocalizedData('journalThumbnail');
        $thumbUrl = is_array($thumb) && !empty($thumb['uploadName']) ? $publicFiles . rawurlencode($thumb['uploadName']) : '';

        $issue = null;
        $currentIssue = Repo::issue()->getCurrent((int) $journal->getId());
        if ($currentIssue && $currentIssue->getPublished()) {
            $issue = [
                'id' => $currentIssue->getBestIssueId(),
                'short' => $this->shortIssueId($currentIssue),
                'long' => $this->longIssueId($currentIssue),
                'title' => trim((string) $currentIssue->getLocalizedTitle()),
                'datePublished' => $currentIssue->getDatePublished(),
                'dateFormatted' => $this->formatDate((string) $currentIssue->getDatePublished()),
                'coverUrl' => (string) $currentIssue->getLocalizedCoverImageUrl(),
            ];
        }

        return [
            'id' => (int) $journal->getId(),
            'path' => $path,
            'name' => $name,
            'sortName' => $this->fold($name),
            'letter' => $this->letterOf($name),
            'otherName' => $otherName,
            'otherLang' => $otherName !== '' ? str_replace('_', '-', $otherLocale) : '',
            'acronym' => trim((string) $journal->getLocalizedData('acronym')),
            'description' => $this->shorten((string) $journal->getLocalizedDescription(), 240),
            'thumbUrl' => $thumbUrl,
            'thumbAlt' => is_array($thumb) ? (string) ($thumb['altText'] ?? '') : '',
            'printIssn' => trim((string) $journal->getData('printIssn')),
            'onlineIssn' => trim((string) $journal->getData('onlineIssn')),
            'faculty' => $faculty ? $faculty['name'] : '',
            'colour' => $faculty ? $faculty['colour'] : $accent,
            'fields' => $journalFields,
            'issue' => $issue,
        ];
    }

    /* ------------------------------------------------------------------ */
    /* Options                                                            */
    /* ------------------------------------------------------------------ */

    /** Default faculty list (colours: UPJŠ design manual, chapter 1.2 – please verify) */
    protected function defaultFaculties(): string
    {
        return implode("\n", [
            'LF | Lekárska fakulta | Faculty of Medicine | #00823b',
            'PF | Prírodovedecká fakulta | Faculty of Science | #006db2',
            'PravF | Právnická fakulta | Faculty of Law | #b1282e',
            'FVS | Fakulta verejnej správy | Faculty of Public Administration | #f3ae11',
            'FF | Filozofická fakulta | Faculty of Arts | #712069',
            'UPJS | Univerzita Pavla Jozefa Šafárika v Košiciach | Pavol Jozef Šafárik University in Košice | #0D3A7C',
        ]);
    }

    /** @return array code => [name, colour] */
    public function getFaculties(bool $isEnglish): array
    {
        $out = [];
        foreach ($this->parseLines((string) ($this->getOption('upFaculties') ?? $this->defaultFaculties())) as $cols) {
            $code = $cols[0] ?? '';
            if ($code === '') {
                continue;
            }
            $sk = $cols[1] ?? $code;
            $en = ($cols[2] ?? '') !== '' ? $cols[2] : $sk;
            $out[$code] = [
                'name' => $isEnglish ? $en : $sk,
                'colour' => $this->validColour($cols[3] ?? '') ?: $this->getColour('upAccentColour', self::DEFAULT_ACCENT),
            ];
        }
        return $out;
    }

    /** @return array code => [name] */
    public function getFields(bool $isEnglish): array
    {
        $out = [];
        foreach ($this->parseLines((string) $this->getOption('upFields')) as $cols) {
            $code = $cols[0] ?? '';
            if ($code === '' || $code === 'ostatne') {
                continue;
            }
            $sk = $cols[1] ?? $code;
            $en = ($cols[2] ?? '') !== '' ? $cols[2] : $sk;
            $out[$code] = ['name' => $isEnglish ? $en : $sk];
        }
        return $out;
    }

    /** @return array journal path => [faculty, fields[]] */
    public function getJournalAssignment(): array
    {
        $out = [];
        foreach ($this->parseLines((string) $this->getOption('upJournals')) as $cols) {
            $path = $cols[0] ?? '';
            if ($path === '') {
                continue;
            }
            $out[$path] = [
                'faculty' => $cols[1] ?? '',
                'fields' => array_values(array_filter(array_map('trim', explode(',', $cols[2] ?? '')), 'strlen')),
            ];
        }
        return $out;
    }

    /** @return array of [title, text, icon] */
    public function getFeatures(): array
    {
        $icons = ['book', 'doc', 'people', 'open'];
        $out = [];
        foreach ($this->parseLines($this->text('upFeatures', 'features')) as $i => $cols) {
            if (($cols[0] ?? '') === '') {
                continue;
            }
            $out[] = ['title' => $cols[0], 'text' => $cols[1] ?? '', 'icon' => $icons[$i % count($icons)]];
        }
        return array_slice($out, 0, 4);
    }

    public function getBannerMode($request): string
    {
        $mode = (string) ($this->getOption('upBanner') ?: 'photo');
        if ($mode === 'homepage' && $this->getHomepageImageUrl($request) === '') {
            return 'photo';
        }
        return in_array($mode, ['photo', 'homepage', 'plain'], true) ? $mode : 'photo';
    }

    /** Site homepage image (Administration > Site Settings > Appearance), if any */
    public function getHomepageImageUrl($request): string
    {
        $site = $request->getSite();
        $image = $site ? $site->getLocalizedData('homepageImage') : null;
        if (!is_array($image) || empty($image['uploadName'])) {
            return '';
        }
        return $request->getBaseUrl() . '/' . (new PublicFileManager())->getSiteFilesPath() . '/' . rawurlencode($image['uploadName']);
    }

    /** Colours + banner image as CSS custom properties on .up-theme */
    public function getCssVariables(): string
    {
        $request = Application::get()->getRequest();
        $accent = $this->getColour('upAccentColour', self::DEFAULT_ACCENT);
        $gold = $this->getColour('upGoldColour', self::DEFAULT_GOLD);
        $mode = $request ? $this->getBannerMode($request) : 'photo';
        $image = '';
        if ($mode === 'photo') {
            $image = $request->getBaseUrl() . '/' . $this->getPluginPath() . '/images/banner-rektorat.jpg';
        } elseif ($mode === 'homepage') {
            $image = $this->getHomepageImageUrl($request);
        }
        [$r, $g, $b] = $this->rgb($accent);

        return '.up-theme{'
            . '--up-ink:' . $accent . ';'
            . '--up-ink-rgb:' . $r . ',' . $g . ',' . $b . ';'
            . '--up-ink-dark:' . $this->mix($accent, '#000000', 0.25) . ';'
            . '--up-ink-light:' . $this->mix($accent, '#ffffff', 0.9) . ';'
            . '--up-ink-line:' . $this->mix($accent, '#ffffff', 0.72) . ';'
            . '--up-gold:' . $gold . ';'
            . '--up-gold-text:' . $this->mix($gold, '#000000', 0.27) . ';'
            . '--up-gold-soft:' . $this->mix($gold, '#ffffff', 0.35) . ';'
            . ($image !== '' ? '--up-banner-image:url("' . str_replace('"', '%22', $image) . '");' : '')
            . '}';
    }

    /* ------------------------------------------------------------------ */
    /* Helpers                                                            */
    /* ------------------------------------------------------------------ */

    /** Multilingual option, or the built-in text from the locale file */
    protected function text(string $option, string $key): string
    {
        $value = $this->getLocalizedOption($option);
        if (is_array($value)) {
            $value = reset($value);
        }
        $value = trim((string) $value);
        return $value !== '' ? $value : __('plugins.themes.upjsPortal.default.' . $key);
    }

    protected function richText(string $option, string $key): string
    {
        $value = $this->getLocalizedOption($option);
        if (is_array($value)) {
            $value = reset($value);
        }
        $value = trim((string) $value);
        return trim(strip_tags($value)) !== '' ? $value : __('plugins.themes.upjsPortal.default.' . $key);
    }

    /** "a | b | c" lines → [[a, b, c], …]; empty lines and lines starting with # are skipped */
    public function parseLines(string $text): array
    {
        $out = [];
        foreach (preg_split('/\R/u', $text) as $line) {
            $line = trim($line);
            if ($line === '' || str_starts_with($line, '#') && !preg_match('/^#[0-9a-f]{3,6}\b/i', $line)) {
                continue;
            }
            $out[] = array_map('trim', explode('|', $line));
        }
        return $out;
    }

    protected function splitList(string $text): array
    {
        return array_values(array_filter(array_map('trim', explode('|', $text)), 'strlen'));
    }

    protected function getColour(string $option, string $default): string
    {
        return $this->validColour((string) $this->getOption($option)) ?: $default;
    }

    protected function validColour(string $value): string
    {
        $value = trim($value);
        if (preg_match('/^#([0-9a-f]{3}|[0-9a-f]{6})$/i', $value)) {
            return $value;
        }
        return '';
    }

    /** @return int[] [r, g, b] */
    protected function rgb(string $hex): array
    {
        $hex = ltrim($hex, '#');
        if (strlen($hex) === 3) {
            $hex = $hex[0] . $hex[0] . $hex[1] . $hex[1] . $hex[2] . $hex[2];
        }
        return [hexdec(substr($hex, 0, 2)), hexdec(substr($hex, 2, 2)), hexdec(substr($hex, 4, 2))];
    }

    /** Mix $hex with $with (weight 0–1 of $with) */
    protected function mix(string $hex, string $with, float $weight): string
    {
        $a = $this->rgb($hex);
        $b = $this->rgb($with);
        $c = [];
        for ($i = 0; $i < 3; $i++) {
            $c[] = (int) round($a[$i] * (1 - $weight) + $b[$i] * $weight);
        }
        return sprintf('#%02x%02x%02x', ...$c);
    }

    /** Lowercase ASCII form used for sorting and the A–Z letter */
    protected function fold(string $s): string
    {
        if (class_exists('\Transliterator') && ($t = \Transliterator::create('Any-Latin; Latin-ASCII'))) {
            $s = (string) $t->transliterate($s);
        } elseif (function_exists('iconv')) {
            $s = (string) @iconv('UTF-8', 'ASCII//TRANSLIT//IGNORE', $s);
        }
        return strtolower($s);
    }

    protected function letterOf(string $name): string
    {
        $folded = strtoupper(ltrim($this->fold($name), " \t\"'„“([{"));
        $letter = $folded !== '' ? $folded[0] : '#';
        return preg_match('/[A-Z]/', $letter) ? $letter : '#';
    }

    protected function shorten(string $html, int $max): string
    {
        $text = html_entity_decode(strip_tags(str_replace(['</p>', '<br>', '<br/>', '<br />'], ' ', $html)), ENT_QUOTES | ENT_HTML5, 'UTF-8');
        $text = trim(preg_replace('/\s+/u', ' ', $text));
        if (mb_strlen($text) <= $max) {
            return $text;
        }
        $cut = mb_substr($text, 0, $max);
        $space = mb_strrpos($cut, ' ');
        return rtrim(mb_substr($cut, 0, $space ?: $max), " ,.;:–-") . '…';
    }

    /** Publication date: "15. 6. 2026" (sk) / "15 Jun 2026" (en), independent of the site date format setting */
    protected function formatDate(string $date): string
    {
        $time = $date !== '' ? strtotime($date) : false;
        if (!$time) {
            return '';
        }
        return str_starts_with(Locale::getLocale(), 'en') ? date('j M Y', $time) : date('j. n. Y', $time);
    }

    /** "20 / 1 / 2026" */
    protected function shortIssueId($issue): string
    {
        $parts = [];
        if ($issue->getShowVolume() && (string) $issue->getVolume() !== '') {
            $parts[] = $issue->getVolume();
        }
        if ($issue->getShowNumber() && (string) $issue->getNumber() !== '') {
            $parts[] = $issue->getNumber();
        }
        if ($issue->getShowYear() && (string) $issue->getYear() !== '') {
            $parts[] = $issue->getYear();
        }
        return $parts ? implode(' / ', $parts) : trim((string) $issue->getLocalizedTitle());
    }

    /** "Ročník 20 · 2026 · č. 1" */
    protected function longIssueId($issue): string
    {
        $parts = [];
        if ($issue->getShowVolume() && (string) $issue->getVolume() !== '') {
            $parts[] = __('plugins.themes.upjsPortal.issue.volume', ['volume' => $issue->getVolume()]);
        }
        if ($issue->getShowYear() && (string) $issue->getYear() !== '') {
            $parts[] = $issue->getYear();
        }
        if ($issue->getShowNumber() && (string) $issue->getNumber() !== '') {
            $parts[] = __('plugins.themes.upjsPortal.issue.number', ['number' => $issue->getNumber()]);
        }
        return $parts ? implode(' · ', $parts) : trim((string) $issue->getLocalizedTitle());
    }

    /** Same list as the native language block: [locale => name] */
    protected function getLanguages($context): array
    {
        $request = Application::get()->getRequest();
        $locales = $context ? $context->getSupportedLocales() : ($request->getSite() ? $request->getSite()->getSupportedLocales() : []);
        return Locale::getFormattedDisplayNames((array) $locales, Locale::getLocales(), LocaleMetadata::LANGUAGE_LOCALE_ONLY);
    }
}
