<?php

/**
 * @file plugins/themes/sicJournalTheme/SicJournalThemePlugin.php
 *
 * STUDIA IURIDICA Cassoviensia (Faculty of Law, UPJŠ) – child theme of the OJS Default theme (OJS 3.5).
 *
 * 1.0.0 (2026-12-31): built on the Thaiszia theme 2.9.4 (layout of the GC theme): same helpers, article,
 * search and archive data; own header, home page, issue page, archive, section menu and footer
 * according to the design approved on 2026-12-31. The layout style sheet (styles/gc-base.css)
 * and the SIC graphics (styles/sic-1.0.2.css) are shipped with the theme.
 */

namespace APP\plugins\themes\sicJournalTheme;

use APP\core\Application;
use APP\facades\Repo;
use APP\issue\Collector;
use Illuminate\Support\Facades\DB;
use PKP\controlledVocab\ControlledVocab;
use PKP\submission\PKPSubmission;
use PKP\facades\Locale;
use PKP\i18n\LocaleMetadata;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class SicJournalThemePlugin extends ThemePlugin
{
    /** Templates shown without the section menu (they have their own layout) */
    public const FULL_WIDTH_TEMPLATES = [
        'frontend/pages/article.tpl',
        'frontend/pages/indexJournal.tpl',
    ];

    /** Pages listed under "For authors" in the section menu and the footer; the other menu items are "Journal" */
    public const AUTHOR_PAGES = ['about/submissions', 'licencne-podmienky', 'zasielanie-prispevku'];

    /** Number of articles of the current issue on the home page */
    public const HOME_ARTICLES = 3;

    /** Number of newest issues shown as covers at the top of the archive */
    public const ARCHIVE_LATEST = 2;

    /** Databases in the strip under the banner (home page): label, year of registration, link */
    public const INDEXING = [
        ['label' => 'Scopus', 'note' => '2023', 'highlight' => true, 'url' => 'https://www.scopus.com/sources'],
        ['label' => 'HeinOnline', 'note' => '2023', 'highlight' => false, 'url' => 'https://heinonline.org/'],
        ['label' => 'Index Copernicus', 'note' => '2019', 'highlight' => false, 'url' => 'https://journals.indexcopernicus.com/'],
        ['label' => 'ERIH PLUS', 'note' => '2015', 'highlight' => false, 'url' => 'https://kanalregister.hkdir.no/publiseringskanaler/erihplus/'],
        ['label' => 'Crossref', 'note' => '2015', 'highlight' => false, 'url' => 'https://search.crossref.org/?q=1339-3995'],
    ];

    public function init()
    {
        $this->setParent('defaultthemeplugin');

        $this->addStyle('gcass-fonts', 'styles/fonts.css');
        $this->addStyle('sic-base', 'styles/gc-base.css');
        $this->addStyle('sic-skin', 'styles/sic-1.0.2.css');
        $this->addScript('sic', 'js/gcass.js');

        Hook::add('TemplateManager::display', $this->assignTemplateData(...));

        // Keyword links: search/search?keyword=… lists exactly the articles that have this keyword
        Hook::add('SubmissionSearch::retrieveResults', $this->keywordSearch(...));
    }

    public function getDisplayName()
    {
        return __('plugins.themes.sicJournal.name');
    }

    public function getDescription()
    {
        return __('plugins.themes.sicJournal.description');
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
            'sicAuthorPages' => self::AUTHOR_PAGES,
            'sicHomeArticles' => self::HOME_ARTICLES,
        ]);

        // Sidebar on all pages except the article page (which has its own right column)
        if ($templateMgr->getTemplateVars('isFullWidth') === null) {
            $templateMgr->assign('isFullWidth', in_array($template, self::FULL_WIDTH_TEMPLATES, true));
        }
        $templateMgr->assign('gcRequestedPage', (string) $request->getRequestedPage());

        if ($template === 'frontend/pages/article.tpl') {
            $publication = $templateMgr->getTemplateVars('publication');
            if ($publication) {
                $templateMgr->assign($this->getAuthorData($publication));
                $templateMgr->assign('gcPublicationLanguage', $this->getLanguageName((string) $publication->getData('locale')));
            }
        }

        if ($template === 'frontend/pages/indexJournal.tpl' && $context) {
            $templateMgr->assign('gcAboutText', (string) $context->getLocalizedData('description'));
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

        $older = [];
        foreach ($byYear as $year => $issues) {
            // SIC: every year is listed (newest issue first), the newest issues are also shown as covers
            usort($issues, fn($a, $b) => strnatcmp((string) $b->getNumber(), (string) $a->getNumber()));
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
