<?php

/**
 * @file plugins/themes/thaisziaTheme/ThaisziaThemePlugin.php
 *
 * Thaiszia – Journal of Botany: child theme of the OJS Default theme (OJS 3.5).
 *
 * Design "herbarium sheet" (approved preview v6, 17 Dec 2026):
 *  - white top bar (ISSN, DOI prefix, languages, user menu)
 *  - dark green masthead (journal name, subtitle, logos) and a separate green navigation row
 *  - home page: scope + specimen sheet, facts strip, current issue with numbered articles,
 *    announcements, OJS sidebar, namesake band (Lajos Thaisz)
 *  - dark footer with journal links, contact, publisher and the OJS/PKP notice
 *
 * Overridden templates: frontend/components/header.tpl, frontend/components/footer.tpl,
 * frontend/pages/indexJournal.tpl; 1.1.0: article page (pages/article.tpl, objects/article_details.tpl,
 * objects/galley_link.tpl, citation block of the Citation Style Language plugin) and issue page
 * (pages/issue.tpl, objects/issue_toc.tpl) with the layout of the GC theme. Article, issue and
 * archive pages are shown without the OJS sidebar. Other pages use the Default theme templates.
 */

namespace APP\plugins\themes\thaisziaTheme;

use APP\core\Application;
use PKP\facades\Locale;
use PKP\i18n\LocaleMetadata;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class ThaisziaThemePlugin extends ThemePlugin
{
    /** Year of the first volume (facts strip on the home page) */
    public const DEFAULT_FIRST_YEAR = '1991';

    /**
     * 1.1.0: pages shown without the OJS sidebar (as in the GC theme). The article and issue pages
     * have their own right column; the archive is a grid of issues over the full width.
     */
    public const FULL_WIDTH_TEMPLATES = [
        'frontend/pages/article.tpl',
        'frontend/pages/issue.tpl',
        'frontend/pages/issueArchive.tpl',
    ];

    /** Databases shown in the "Indexed in" block (editable in the theme options) */
    public const DEFAULT_INDEXING = 'Web of Science/BIOSIS, Scopus, CAB International, Excerpta Botanica, Kew Record';

    public function init()
    {
        $this->setParent('defaultthemeplugin');

        $this->addOption('thzScopeTitle', 'FieldText', [
            'label' => __('plugins.themes.thaiszia.option.scopeTitle.label'),
            'description' => __('plugins.themes.thaiszia.option.scopeTitle.description'),
            'isMultilingual' => true,
        ]);
        $this->addOption('thzFirstYear', 'FieldText', [
            'label' => __('plugins.themes.thaiszia.option.firstYear.label'),
            'description' => __('plugins.themes.thaiszia.option.firstYear.description'),
            'default' => self::DEFAULT_FIRST_YEAR,
        ]);
        $this->addOption('thzIndexing', 'FieldText', [
            'label' => __('plugins.themes.thaiszia.option.indexing.label'),
            'description' => __('plugins.themes.thaiszia.option.indexing.description'),
            'default' => self::DEFAULT_INDEXING,
        ]);

        $this->addStyle('thaiszia-fonts', 'styles/fonts.css');
        $this->addStyle('thaiszia', 'styles/thaiszia.css');

        Hook::add('TemplateManager::display', $this->assignTemplateData(...));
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
     * Values used by the header, footer and home page templates.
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
        $context = $request ? $request->getContext() : null;
        $requestedPage = $request ? (string) $request->getRequestedPage() : '';

        $templateMgr->assign([
            'thzThemeUrl' => ($request ? $request->getBaseUrl() : '') . '/' . $this->getPluginPath(),
            'thzLang' => substr((string) Locale::getLocale(), 0, 2),
            'thzLanguages' => $this->getLanguages($context),
            'thzIsHome' => ($requestedPage === '' || $requestedPage === 'index') && $template === 'frontend/pages/indexJournal.tpl',
            'thzPrintIssn' => $context ? trim((string) $context->getData('printIssn')) : '',
            'thzOnlineIssn' => $context ? trim((string) $context->getData('onlineIssn')) : '',
            'thzDoiPrefix' => $context ? trim((string) $context->getData('doiPrefix')) : '',
            'thzContactEmail' => $context ? trim((string) $context->getData('contactEmail')) : '',
            'thzMailingAddress' => $context ? trim((string) $context->getData('mailingAddress')) : '',
            'thzLicence' => $context ? $this->getLicenceLabel((string) $context->getData('licenseUrl')) : '',
            'thzIndexing' => $this->getIndexing(),
        ]);

        // 1.1.0: no sidebar on the article, issue and archive pages
        if ($templateMgr->getTemplateVars('isFullWidth') === null) {
            $templateMgr->assign('isFullWidth', in_array($template, self::FULL_WIDTH_TEMPLATES, true));
        }

        // 1.1.0: article page – authors with numbered affiliations, language of the article
        if ($template === 'frontend/pages/article.tpl') {
            $publication = $templateMgr->getTemplateVars('publication');
            if ($publication) {
                $templateMgr->assign($this->getAuthorData($publication));
                $templateMgr->assign('thzPublicationLanguage', $this->getLanguageName((string) $publication->getData('locale')));
            }
        }

        if ($template === 'frontend/pages/indexJournal.tpl' && $context) {
            $issue = $templateMgr->getTemplateVars('issue');
            $sections = $templateMgr->getTemplateVars('publishedSubmissions');
            $templateMgr->assign([
                'thzScopeTitle' => $this->localizedOptionOrDefault('thzScopeTitle', 'plugins.themes.thaiszia.home.scopeTitle'),
                'thzDescription' => (string) $context->getLocalizedData('description'),
                'thzFirstYear' => $this->getFirstYear(),
                'thzVolume' => ($issue && is_callable([$issue, 'getVolume'])) ? (int) $issue->getVolume() : 0,
                'thzArticleCount' => $this->countArticles($sections),
                'thzFeatured' => $this->getFeaturedArticle($sections),
            ]);
        }

        return Hook::CONTINUE;
    }

    /** Languages of the journal for the switcher in the top bar */
    protected function getLanguages($context): array
    {
        $request = Application::get()->getRequest();
        $locales = $context ? $context->getSupportedLocales() : ($request ? $request->getSite()->getSupportedLocales() : []);
        return Locale::getFormattedDisplayNames($locales, Locale::getLocales(), LocaleMetadata::LANGUAGE_LOCALE_ONLY);
    }

    /** 1.1.0: name of the article language ("English") */
    protected function getLanguageName(string $locale): string
    {
        if ($locale === '') {
            return '';
        }
        $names = Locale::getSubmissionLocaleDisplayNames([$locale]);
        return (string) ($names[$locale] ?? $locale);
    }

    /**
     * 1.1.0: authors with the numbers of their affiliations; each affiliation is listed once
     * (taken over from the GC theme). Numbers are shown only with more than one affiliation.
     *
     * @return array{thzAuthors: array, thzAffiliations: array, thzNumberAffiliations: bool}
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
            'thzAuthors' => $authors,
            'thzAffiliations' => $affiliations,
            'thzNumberAffiliations' => count($affiliations) > 1,
        ];
    }

    /** "CC BY 4.0" from https://creativecommons.org/licenses/by/4.0/ */
    public function getLicenceLabel(string $url): string
    {
        if (preg_match('#creativecommons\.org/licenses/([a-z\-]+)/(\d+\.\d+)#i', $url, $m)) {
            return 'CC ' . strtoupper($m[1]) . ' ' . $m[2];
        }
        return '';
    }

    public function getIndexing(): array
    {
        $value = trim((string) $this->getOption('thzIndexing'));
        if ($value === '') {
            return [];
        }
        return array_values(array_filter(array_map('trim', explode(',', $value)), fn ($v) => $v !== ''));
    }

    public function getFirstYear(): string
    {
        $value = trim((string) $this->getOption('thzFirstYear'));
        return preg_match('/^\d{4}$/', $value) ? $value : self::DEFAULT_FIRST_YEAR;
    }

    /** Number of articles in the current issue */
    public function countArticles($sections): int
    {
        $count = 0;
        foreach ((array) $sections as $section) {
            $count += count((array) ($section['articles'] ?? []));
        }
        return $count;
    }

    /**
     * First article of the current issue for the label on the specimen sheet.
     *
     * @return array{title:string, authors:string, pages:string}|array{}
     */
    public function getFeaturedArticle($sections): array
    {
        foreach ((array) $sections as $section) {
            foreach ((array) ($section['articles'] ?? []) as $article) {
                $publication = is_callable([$article, 'getCurrentPublication']) ? $article->getCurrentPublication() : null;
                if (!$publication) {
                    continue;
                }
                return [
                    'title' => trim(strip_tags((string) $publication->getLocalizedTitle(null, 'html'), '<i><em>')),
                    'authors' => (string) $publication->getShortAuthorString(),
                    'pages' => trim((string) $publication->getData('pages')),
                ];
            }
        }
        return [];
    }

    protected function localizedOptionOrDefault(string $option, string $localeKey): string
    {
        // getLocalizedOption() throws a TypeError when the option was never saved (null instead of array)
        $raw = $this->getOption($option);
        $value = is_array($raw) ? $this->getLocalizedOption($option) : $raw;
        if (is_array($value)) {
            $value = reset($value);
        }
        $value = trim((string) $value);
        return $value !== '' ? $value : __($localeKey);
    }
}
