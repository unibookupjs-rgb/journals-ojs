<?php

/**
 * @file plugins/themes/thaisziaTheme/ThaisziaThemePlugin.php
 *
 * Thaiszia – Journal of Botany – child theme of the OJS Default theme (OJS 3.5).
 *
 * 2.0.0 (2026-12-30): rebuilt on the GC theme (gcTheme 1.3.1) – same templates and layout as
 * Geographia Cassoviensis, Thaiszia graphics (green + gold, Crimson Text + Inter, herbarium motifs).
 * The GC journal style sheet is shipped with the theme (styles/gc-base.css) plus styles/thaiszia.css.
 *
 * Minimal template layer required by the approved design:
 *  - header (top bar, map masthead with text title + localized subtitle, navigation row)
 *  - home page / issue table of contents (cover + issue data + article list)
 *  - article detail (meta row, action column, citation panel)
 *  - issue archive (grouped by year, archive search + year filter)
 *
 * All visual styling lives in the journal style sheet (gcass.css) uploaded in
 * Settings > Website > Appearance > Journal style sheet.
 *
 * 1.2.0: primary menu with a Home link and parent pages (gcPrimaryMenu.tpl), section menu
 *        at the top of the right column (gcSectionNav.tpl, $gcUrlBase + $gcNavKey),
 *        SCImago widget and open access section on the home page, Faculty of Science
 *        in the journal details and the footer.
 * 1.2.2: submissions page with "Copyright and licence" and a short privacy note.
 * 1.3.0: citations from OpenAlex under the article details (loaded in the browser).
 * 1.3.1: changes from OJS 3.5.0-6/7 core templates: copyright statement escaped in
 *        article_details.tpl (security fix), explicit page router in article and galley links.
 *
 * INSTALLED AS "GC" (plugins/themes/gcTheme) on 2026-12-15 next to the original gcassTheme,
 * which stays installed unchanged. Same templates, texts and behaviour; only the plugin
 * folder, class and display name differ.
 *
 * RECONSTRUCTION NOTE (2026-12-15): this PHP file is not publicly readable on the server.
 * It was rebuilt from version 1.1.2 plus the template variables required by the
 * 1.3.0 templates and the behaviour observed on journals.upjs.sk/index.php/gcass.
 */

namespace APP\plugins\themes\thaisziaTheme;

use APP\core\Application;
use APP\facades\Repo;
use APP\file\PublicFileManager;
use APP\issue\Collector;
use Illuminate\Support\Facades\DB;
use PKP\controlledVocab\ControlledVocab;
use PKP\submission\PKPSubmission;
use PKP\facades\Locale;
use PKP\i18n\LocaleMetadata;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class ThaisziaThemePlugin extends ThemePlugin
{
    /**
     * Templates shown without the right-hand sidebar. The article page has its own
     * right column (PDF, citation, bibliographic details); all other pages show the sidebar.
     */
    public const FULL_WIDTH_TEMPLATES = [
        'frontend/pages/article.tpl',
        // 1.1.0: own layout without the OJS sidebar (home page, issue with its own right column, archive)
        'frontend/pages/indexJournal.tpl',
        'frontend/pages/issue.tpl',
        'frontend/pages/issueArchive.tpl',
    ];

    /** 1.1.0: custom pages (Navigation menu > custom page path) shown without the sidebar */
    public const FULL_WIDTH_PAGES = ['subscription'];

    /** 1.2.0: SCImago Journal & Country Rank id of Thaiszia – Journal of Botany (home page widget) */
    public const SCIMAGO_ID = '19600166213';

    /** 1.1.0: number of newest issues shown as covers at the top of the archive */
    public const ARCHIVE_LATEST = 6;

    /**
     * 1.0.7: indexing and metrics strip under the banner (home page).
     * label = shown text, note = locale key of the small line (or literal text), url = database page.
     */
    public const INDEXING = [
        ['label' => 'Web of Science', 'note' => 'BIOSIS · Clarivate', 'noteKey' => '', 'highlight' => true,
            'url' => 'https://mjl.clarivate.com/search-results?issn=1210-0420'],
        ['label' => 'Scopus', 'note' => 'Elsevier · SJR', 'noteKey' => '', 'highlight' => false,
            'url' => 'https://www.scimagojr.com/journalsearch.php?q=19600166213&tip=sid'],
        ['label' => 'CAB International', 'note' => 'CAB Abstracts', 'noteKey' => '', 'highlight' => false,
            'url' => 'https://www.cabidigitallibrary.org/'],
        ['label' => 'Excerpta Botanica', 'note' => 'Kew Record', 'noteKey' => '', 'highlight' => false,
            'url' => 'https://www.kew.org/science/'],
    ];

    public function init()
    {
        $this->setParent('defaultthemeplugin');

        // Localized, editable text shown in the banner under the journal name (Settings > Website > Appearance > Theme)
        $this->addOption('gcSubtitle', 'FieldText', [
            'label' => __('plugins.themes.gcass.option.subtitle.label'),
            'description' => __('plugins.themes.gcass.option.subtitle.description'),
            'isMultilingual' => true,
        ]);
        // Journal logo (Settings > Website > Appearance > Logo): beside the text title, or alone
        $this->addOption('gcLogoMode', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.gcass.option.logoMode.label'),
            'description' => __('plugins.themes.gcass.option.logoMode.description'),
            'options' => [
                ['value' => 'beside', 'label' => __('plugins.themes.gcass.option.logoMode.beside')],
                ['value' => 'logo', 'label' => __('plugins.themes.gcass.option.logoMode.logo')],
            ],
            'default' => 'beside',
        ]);
        // Header band: map supplied with the theme (default), the journal's homepage image, or solid navy.
        // Both images are tinted dark blue in gcass.css (--gc-header-tint).
        $this->addOption('gcHeaderBackground', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.gcass.option.headerBackground.label'),
            'description' => __('plugins.themes.gcass.option.headerBackground.description'),
            'options' => [
                ['value' => 'map', 'label' => __('plugins.themes.gcass.option.headerBackground.map')],
                ['value' => 'image', 'label' => __('plugins.themes.gcass.option.headerBackground.image')],
                ['value' => 'navy', 'label' => __('plugins.themes.gcass.option.headerBackground.navy')],
            ],
            'default' => 'map',
        ]);

        $this->addStyle('gcass-fonts', 'styles/fonts.css');
        // 2.0.0: GC layout (journal style sheet of GC) + Thaiszia skin, both shipped with the theme
        $this->addStyle('thaiszia-base', 'styles/gc-base.css');
        $this->addStyle('thaiszia-skin', 'styles/thaiszia.css');
        $this->addScript('gcass', 'js/gcass.js');

        // Header background image (see getHeaderImageUrl)
        $request = Application::get()->getRequest();
        if ($url = $this->getHeaderImageUrl($request)) {
            $this->addStyle('gcass-header-image', '.gc-theme.gc-header--image{--gc-header-image:url("' . $url . '")}', ['inline' => true]);
        }
        // 1.0.7: cathedral silhouette in the footer (image shipped with the theme)
        if ($request) {
            $this->addStyle('gcass-silhouette', '.gc-theme{--gc-silhouette:url("' . $request->getBaseUrl() . '/' . $this->getPluginPath() . '/images/silhouette.png")}', ['inline' => true]);
        }

        Hook::add('TemplateManager::display', $this->assignTemplateData(...));

        // Keyword links: search/search?keyword=… lists exactly the articles that have this keyword
        Hook::add('SubmissionSearch::retrieveResults', $this->keywordSearch(...));
    }

    public function getDisplayName()
    {
        return __('plugins.themes.thaiszia.name');
    }

    public function getDescription()
    {
        return __('plugins.themes.thaiszia.description');
    }

    /**
     * Assign the few derived values the templates need.
     *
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

        $templateMgr->assign([
            'gcSubtitle' => $this->localizedOptionOrDefault('gcSubtitle', 'plugins.themes.gcass.subtitle'),
            'gcLanguages' => $this->getLanguages($context),
            // 1.0.7: top bar (ISSN + contact from the journal settings), indexing strip, default logo
            'gcPrintIssn' => $context ? trim((string) $context->getData('printIssn')) : '',
            'gcOnlineIssn' => $context ? trim((string) $context->getData('onlineIssn')) : '',
            'gcContactEmail' => $context ? trim((string) $context->getData('contactEmail')) : '',
            'gcIndexing' => self::INDEXING,
            'gcThemeUrl' => $request->getBaseUrl() . '/' . $this->getPluginPath(),
            // 1.2.0: language of the page (sk/en), editorial office address in the page language,
            // base URL and key of the current page for the menu and the section menu in the right column
            'gcLang' => substr((string) Locale::getLocale(), 0, 2),
            'gcMailingAddress' => $context ? $this->getMailingAddress($context) : '',
            'gcUrlBase' => $this->getUrlBase($request),
            'gcNavKey' => $this->getNavKey($request),
        ]);

        // Thaiszia 2.8.0: current issue (cover + link) for the right column of inner pages
        $thzIssue = null;
        try {
            $thzIssue = $context ? Repo::issue()->getCurrent($context->getId()) : null;
        } catch (\Throwable $e) {
            $thzIssue = null;
        }
        $templateMgr->assign([
            'thzCurrentIssueId' => $thzIssue ? $thzIssue->getBestIssueId() : null,
            'thzCurrentIssueCover' => $thzIssue ? (string) $thzIssue->getLocalizedCoverImageUrl() : '',
            'thzCurrentIssueTitle' => $thzIssue ? (string) $thzIssue->getIssueIdentification() : '',
        ]);

        // 1.0.7: current issue circle in the banner (home page) – volume in Roman numerals
        if ($template === 'frontend/pages/indexJournal.tpl') {
            $issue = $templateMgr->getTemplateVars('issue');
            $templateMgr->assign('gcVolumeRoman', ($issue && is_callable([$issue, 'getVolume'])) ? $this->toRoman((int) $issue->getVolume()) : '');
        }

        // Sidebar on all pages except the article page (which has its own right column)
        if ($templateMgr->getTemplateVars('isFullWidth') === null) {
            $templateMgr->assign('isFullWidth', in_array($template, self::FULL_WIDTH_TEMPLATES, true)
                || in_array((string) $request->getRequestedPage(), self::FULL_WIDTH_PAGES, true));
        }
        $templateMgr->assign('gcRequestedPage', (string) $request->getRequestedPage());

        // Logo in the masthead
        $logo = $templateMgr->getTemplateVars('displayPageHeaderLogo');
        $hasLogo = is_array($logo) && !empty($logo['uploadName']);
        $templateMgr->assign([
            'gcHasLogo' => $hasLogo,
            'gcLogoOnly' => $hasLogo && $this->getOption('gcLogoMode') === 'logo',
            'gcHeaderImage' => $this->getHeaderImageUrl($request) !== '',
        ]);

        if ($template === 'frontend/pages/article.tpl') {
            $publication = $templateMgr->getTemplateVars('publication');
            if ($publication) {
                $templateMgr->assign($this->getAuthorData($publication));
                $templateMgr->assign('gcPublicationLanguage', $this->getLanguageName((string) $publication->getData('locale')));
            }
        }

        if ($template === 'frontend/pages/indexJournal.tpl' && $context) {
            $templateMgr->assign('gcJournalFacts', $this->getJournalFacts($context));
            $templateMgr->assign('gcAboutText', (string) $context->getLocalizedData('description'));
            // 1.2.0: SCImago widget under the journal text
            $templateMgr->assign('gcScimagoId', self::SCIMAGO_ID);
        }

        // 1.1.0: issue page – volume in Roman numerals for the issue facts box
        if (in_array($template, ['frontend/pages/issue.tpl', 'frontend/pages/indexJournal.tpl'], true)) {
            $issue = $templateMgr->getTemplateVars('issue');
            if ($issue && is_callable([$issue, 'getVolume'])) {
                $templateMgr->assign('gcVolumeRoman', $this->toRoman((int) $issue->getVolume()));
            }
        }

        if ($template === 'frontend/pages/search.tpl') {
            $templateMgr->assign('gcKeyword', $this->getRequestedKeyword($request));
        }

        if ($template === 'frontend/pages/issueArchive.tpl' && $context) {
            $byYear = $this->getIssuesByYear($context->getId());
            $templateMgr->assign([
                'gcIssuesByYear' => $byYear,
                'gcArchiveYears' => $this->getArchiveYears($byYear),
                'gcIssueMonths' => $this->getIssueMonths($byYear),
            ]);
            $templateMgr->assign($this->getArchiveOverview($byYear, (int) $context->getData('currentIssueId')));
        }

        return Hook::CONTINUE;
    }

    /**
     * Journal details for the home page, from the journal settings (only filled values):
     * publisher, ISSN, eISSN, mailing address, contact e-mail.
     *
     * @return array<int, array{label: string, value: string, type: string, class: string}>
     */
    public function getJournalFacts($context): array
    {
        $publisher = trim((string) $context->getData('publisherInstitution'));
        // 1.1.1: the publisher setting is not multilingual in OJS – show the official UPJŠ name in the current language
        if ($publisher === '' || mb_stripos($publisher, 'afárik') !== false) {
            $publisher = __('plugins.themes.gcass.facts.publisherValue');
        }
        $facts = [
            // 1.2.0: faculty first (the journal is published at the Faculty of Science)
            ['plugins.themes.gcass.facts.faculty', __('plugins.themes.gcass.facts.facultyValue'), 'text', 'faculty'],
            ['plugins.themes.gcass.facts.publisher', $publisher, 'text', 'publisher'],
            ['plugins.themes.gcass.facts.issn', trim((string) $context->getData('printIssn')), 'text', 'issn'],
            ['plugins.themes.gcass.facts.eissn', trim((string) $context->getData('onlineIssn')), 'text', 'issn'],
            ['plugins.themes.gcass.facts.address', $this->getMailingAddress($context), 'text', 'address'],
            ['plugins.themes.gcass.facts.email', trim((string) $context->getData('contactEmail')), 'email', 'email'],
        ];
        $out = [];
        foreach ($facts as [$label, $value, $type, $class]) {
            if ($value !== '') {
                $out[] = ['label' => $label, 'value' => $value, 'type' => $type, 'class' => $class];
            }
        }
        return $out;
    }

    /**
     * 1.2.0: editorial office address in the language of the page. The OJS setting
     * (Journal > Contact > Mailing address) is not multilingual, so the theme's localized
     * address is used; the OJS setting is the fallback.
     */
    public function getMailingAddress($context): string
    {
        $address = __('plugins.themes.gcass.address');
        if ($address === '' || $address === 'plugins.themes.gcass.address' || str_starts_with($address, '##')) {
            $address = trim((string) $context->getData('mailingAddress'));
        }
        return $address;
    }

    /**
     * 1.2.0: URL of the journal in the current language with a trailing slash
     * (e.g. https://journals.upjs.sk/index.php/gcass/sk/). Menu item URLs minus this
     * prefix give keys like "about", "about/submissions" or "redakcna-rada".
     */
    public function getUrlBase($request): string
    {
        $context = $request ? $request->getContext() : null;
        if (!$context) {
            return '';
        }
        $indexUrl = (string) $request->getDispatcher()->url($request, Application::ROUTE_PAGE, $context->getPath(), 'index');
        $indexUrl = preg_replace('#[?\#].*$#', '', $indexUrl);
        return rtrim((string) preg_replace('#/index$#', '', $indexUrl), '/') . '/';
    }

    /**
     * 1.2.0: key of the current page, comparable with menu item URLs:
     * "index" (home), "about", "about/contact", "issue/archive", custom page path …
     */
    public function getNavKey($request): string
    {
        if (!$request || !$request->getContext()) {
            return '';
        }
        $page = (string) $request->getRequestedPage();
        $op = (string) $request->getRequestedOp();
        if ($page === '' || $page === 'index') {
            return 'index';
        }
        return ($op === '' || $op === 'index') ? $page : $page . '/' . $op;
    }

    /**
     * URL of the image behind the header band, or '' for solid navy.
     *  - "map" (default): images/header-map.jpg supplied with the theme
     *  - "image": the journal's homepage image (Appearance > Homepage image); the theme map if none is uploaded
     *  - "navy": no image
     */
    public function getHeaderImageUrl($request): string
    {
        $mode = $this->getOption('gcHeaderBackground') ?: 'map';
        if ($mode === 'navy' || !$request) {
            return '';
        }
        $context = $request->getContext();
        if ($mode === 'image' && $context && ($image = $context->getLocalizedData('homepageImage')) && !empty($image['uploadName'])) {
            $publicFileManager = new PublicFileManager();
            return $request->getBaseUrl() . '/' . $publicFileManager->getContextFilesPath($context->getId()) . '/' . rawurlencode($image['uploadName']);
        }
        return $request->getBaseUrl() . '/' . $this->getPluginPath() . '/images/header-map.jpg';
    }

    /** Localized theme option, falling back to the theme's locale file. */
    protected function localizedOptionOrDefault(string $option, string $localeKey): string
    {
        // 2.0.1: an option never saved in this journal makes getLocalizedOption() throw a TypeError
        // (getBestLocalizedData(null)) – that stopped all template variables from being assigned
        try {
            $value = $this->getLocalizedOption($option);
        } catch (\Throwable $e) {
            $value = $this->getOption($option);
        }
        if (is_array($value)) {
            $value = reset($value);
        }
        $value = trim((string) $value);
        return $value !== '' ? $value : __($localeKey);
    }

    /**
     * 1.1.0: archive overview – newest issues as covers, older years as rows.
     *
     * @param array $byYear year => Issue[] (newest year first)
     * @return array template variables gcArchiveLatest, gcArchiveOlder, gcArchiveStats, gcIssueRoman, gcCurrentIssueId
     */
    public function getArchiveOverview(array $byYear, int $currentIssueId): array
    {
        $all = [];
        $roman = [];
        $volumes = [];
        foreach ($byYear as $year => $issues) {
            usort($issues, fn($a, $b) => strnatcmp((string) $b->getNumber(), (string) $a->getNumber()));
            foreach ($issues as $issue) {
                $all[] = $issue;
                $roman[$issue->getId()] = $this->toRoman((int) $issue->getVolume());
                if ($issue->getVolume()) {
                    $volumes[$issue->getVolume()] = true;
                }
            }
        }
        $latest = array_slice($all, 0, self::ARCHIVE_LATEST);
        $shown = array_map(fn($i) => $i->getId(), $latest);

        $older = [];
        foreach ($byYear as $year => $issues) {
            $ids = array_map(fn($i) => $i->getId(), $issues);
            if (!array_diff($ids, $shown)) {
                continue;   // whole year already shown as covers
            }
            usort($issues, fn($a, $b) => strnatcmp((string) $a->getNumber(), (string) $b->getNumber()));
            $first = reset($issues);
            $older[$year] = ['roman' => $first ? $this->toRoman((int) $first->getVolume()) : '', 'issues' => $issues];
        }

        $years = array_filter(array_keys($byYear), 'is_numeric');
        return [
            'gcArchiveLatest' => $latest,
            'gcArchiveOlder' => $older,
            'gcArchiveStats' => [
                'from' => $years ? min($years) : '',
                'to' => $years ? max($years) : '',
                'volumes' => count($volumes),
                'issues' => count($all),
            ],
            'gcIssueRoman' => $roman,
            'gcCurrentIssueId' => $currentIssueId ?: ($all ? $all[0]->getId() : 0),
        ];
    }

    /** 1.0.7: arabic number -> Roman numerals (volume in the banner circle). */
    public function toRoman(int $number): string
    {
        if ($number <= 0 || $number > 3999) {
            return $number > 0 ? (string) $number : '';
        }
        $map = ['M' => 1000, 'CM' => 900, 'D' => 500, 'CD' => 400, 'C' => 100, 'XC' => 90,
            'L' => 50, 'XL' => 40, 'X' => 10, 'IX' => 9, 'V' => 5, 'IV' => 4, 'I' => 1];
        $out = '';
        foreach ($map as $roman => $value) {
            while ($number >= $value) {
                $out .= $roman;
                $number -= $value;
            }
        }
        return $out;
    }

    /** Same list as the native language block: [locale => name]. */
    protected function getLanguages($context): array
    {
        $locales = $context ? $context->getSupportedLocales() : Application::get()->getRequest()->getSite()->getSupportedLocales();
        return Locale::getFormattedDisplayNames($locales, Locale::getLocales(), LocaleMetadata::LANGUAGE_LOCALE_ONLY);
    }

    protected function getLanguageName(string $locale): string
    {
        if ($locale === '') {
            return '';
        }
        $names = Locale::getSubmissionLocaleDisplayNames([$locale]);
        return (string) ($names[$locale] ?? $locale);
    }

    /**
     * Authors with numbered, de-duplicated affiliations.
     * Numbers are only shown when the authors have more than one distinct affiliation.
     */
    public function getAuthorData($publication): array
    {
        $affiliations = [];
        $authors = [];
        foreach ($publication->getData('authors') ?? [] as $author) {
            $indexes = [];
            foreach ($author->getAffiliations() ?? [] as $affiliation) {
                $name = trim((string) $affiliation->getLocalizedName());
                if ($name === '') {
                    continue;
                }
                $key = array_search($name, array_column($affiliations, 'name'), true);
                if ($key === false) {
                    $affiliations[] = ['name' => $name, 'ror' => (string) $affiliation->getRor()];
                    $key = count($affiliations) - 1;
                }
                $indexes[] = $key + 1;
            }
            $authors[] = ['author' => $author, 'affiliationIndexes' => array_values(array_unique($indexes))];
        }

        return [
            'gcAuthors' => $authors,
            'gcAffiliations' => $affiliations,
            'gcNumberAffiliations' => count($affiliations) > 1,
        ];
    }

    /**
     * All published issues grouped by year (newest first), so that the archive
     * year filter always covers the whole archive.
     *
     * @return array<int|string, array> [year => Issue[]]
     */
    public function getIssuesByYear(int $contextId): array
    {
        $issues = Repo::issue()->getCollector()
            ->filterByContextIds([$contextId])
            ->filterByPublished(true)
            ->orderBy(Collector::ORDERBY_SEQUENCE)
            ->getMany();

        $byYear = [];
        foreach ($issues as $issue) {
            $year = $issue->getYear();
            if (!$year && $issue->getDatePublished()) {
                $year = (int) substr((string) $issue->getDatePublished(), 0, 4);
            }
            $byYear[$year ?: '—'][] = $issue;
        }
        krsort($byYear, SORT_NATURAL);
        return $byYear;
    }

    /** Number of newest archive years shown expanded (the rest are collapsed) */
    public const ARCHIVE_OPEN_YEARS = 3;

    /**
     * Archive year rows: issue count ("2 čísla"), common volume, expanded or not.
     * The newest ARCHIVE_OPEN_YEARS years with published issues are expanded, so the
     * window moves on automatically when an issue of a new year is published.
     *
     * @param array $byYear year => Issue[] (newest first)
     * @return array year => [count, countLabel, volume, open]
     */
    public function getArchiveYears(array $byYear): array
    {
        $out = [];
        $i = 0;
        foreach ($byYear as $year => $issues) {
            $count = count($issues);
            $volumes = [];
            foreach ($issues as $issue) {
                if ($issue->getShowVolume() && (string) $issue->getVolume() !== '') {
                    $volumes[(string) $issue->getVolume()] = true;
                }
            }
            $out[$year] = [
                'count' => $count,
                'countLabel' => $this->issueCountLabel($count),
                'volume' => count($volumes) === 1 ? (string) array_key_first($volumes) : '',
                'open' => $i < self::ARCHIVE_OPEN_YEARS,
            ];
            $i++;
        }
        return $out;
    }

    /** "1 číslo / 2 čísla / 5 čísel" (sk), "1 issue / 2 issues" (en) */
    protected function issueCountLabel(int $count): string
    {
        if (str_starts_with(Locale::getLocale(), 'sk') || str_starts_with(Locale::getLocale(), 'cs')) {
            $key = $count === 1 ? 'one' : ($count >= 2 && $count <= 4 ? 'few' : 'many');
        } else {
            $key = $count === 1 ? 'one' : 'many';
        }
        return __('plugins.themes.gcass.archiveIssues.' . $key, ['count' => $count]);
    }

    /**
     * Month and year of publication for the archive cards ("december 2025" / "December 2025").
     *
     * @return array issueId => label
     */
    public function getIssueMonths(array $byYear): array
    {
        $sk = ['január', 'február', 'marec', 'apríl', 'máj', 'jún', 'júl', 'august', 'september', 'október', 'november', 'december'];
        $isSk = str_starts_with(Locale::getLocale(), 'sk');
        $out = [];
        foreach ($byYear as $issues) {
            foreach ($issues as $issue) {
                $time = $issue->getDatePublished() ? strtotime((string) $issue->getDatePublished()) : false;
                if ($time) {
                    $out[$issue->getId()] = $isSk ? $sk[(int) date('n', $time) - 1] . ' ' . date('Y', $time) : date('F Y', $time);
                }
            }
        }
        return $out;
    }

    /**
     * Keyword requested by a keyword link (?keyword=…), only when no free-text query is given.
     */
    public function getRequestedKeyword($request): string
    {
        $keyword = trim((string) $request->getUserVar('keyword'));
        $query = trim((string) $request->getUserVar('query'));
        return ($keyword !== '' && $query === '') ? mb_substr($keyword, 0, 255) : '';
    }

    /**
     * Hook SubmissionSearch::retrieveResults.
     *
     * OJS 3.5.0-5 indexes keywords but does not read a keyword filter from the URL
     * (ArticleSearch::getSearchFilters), and its keyword index type (17) overlaps the
     * author and subject types in the bitwise lookup. For ?keyword=… the theme therefore
     * returns exactly the published articles of this journal whose keywords include
     * the term (case-insensitive, whole keyword), newest first. Any other search is
     * left to OJS unchanged.
     *
     * @param string $hookName
     * @param array $args [&$context, &$keywords, $publishedFrom, $publishedTo, $orderBy, $orderDir, $exclude, $page, $itemsPerPage, &$totalResults, &$error, &$results]
     */
    public function keywordSearch($hookName, $args)
    {
        $request = Application::get()->getRequest();
        $term = $request ? $this->getRequestedKeyword($request) : '';
        $context = $args[0] ?: ($request ? $request->getContext() : null);
        if ($term === '' || !$context) {
            return Hook::CONTINUE;
        }

        $ids = $this->findSubmissionIdsByKeyword((int) $context->getId(), $term, $args[2] ?? null, $args[3] ?? null);
        $ids = array_values(array_diff($ids, (array) ($args[6] ?? [])));

        $page = max(1, (int) ($args[7] ?? 1));
        $perPage = max(1, (int) ($args[8] ?? 20));

        $totalResults = &$args[9];
        $results = &$args[11];
        $totalResults = count($ids);
        $results = array_slice($ids, ($page - 1) * $perPage, $perPage);

        return Hook::ABORT;
    }

    /**
     * IDs of published submissions (current publication) in the context with the given keyword.
     *
     * @return int[] newest first
     */
    public function findSubmissionIdsByKeyword(int $contextId, string $term, ?string $publishedFrom = null, ?string $publishedTo = null): array
    {
        $query = DB::table('controlled_vocabs as cv')
            ->join('controlled_vocab_entries as cve', 'cve.controlled_vocab_id', '=', 'cv.controlled_vocab_id')
            ->join('controlled_vocab_entry_settings as cves', function ($join) {
                $join->on('cves.controlled_vocab_entry_id', '=', 'cve.controlled_vocab_entry_id')
                    ->where('cves.setting_name', '=', 'name');
            })
            ->join('publications as p', 'p.publication_id', '=', 'cv.assoc_id')
            ->join('submissions as s', function ($join) {
                $join->on('s.submission_id', '=', 'p.submission_id')
                    ->on('s.current_publication_id', '=', 'p.publication_id');
            })
            ->where('cv.symbolic', '=', ControlledVocab::CONTROLLED_VOCAB_SUBMISSION_KEYWORD)
            ->where('cv.assoc_type', '=', Application::ASSOC_TYPE_PUBLICATION)
            ->where('s.context_id', '=', $contextId)
            ->where('s.status', '=', PKPSubmission::STATUS_PUBLISHED)
            ->whereRaw('LOWER(cves.setting_value) = ?', [mb_strtolower($term)]);

        if ($publishedFrom) {
            $query->where('p.date_published', '>=', $publishedFrom);
        }
        if ($publishedTo) {
            $query->where('p.date_published', '<=', $publishedTo);
        }

        return $query
            ->select('s.submission_id', 'p.date_published')
            ->distinct()
            ->orderByDesc('p.date_published')
            ->orderByDesc('s.submission_id')
            ->get()
            ->pluck('submission_id')
            ->map(fn ($id) => (int) $id)
            ->unique()
            ->values()
            ->all();
    }
}
