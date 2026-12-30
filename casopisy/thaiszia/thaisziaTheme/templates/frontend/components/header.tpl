{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/header.tpl
 *
 * Thaiszia – site header (overrides lib/pkp/templates/frontend/components/header.tpl).
 * Structure (1.0.7): top bar (ISSN, contact, languages, user menu) · brand row (logo + navigation + search) ·
 * map banner (home: journal panel + current issue circle + indexing strip; other pages: narrow map band).
 * Keeps all native hooks/IDs used by OJS: skip links, #siteNav, #navigationPrimary, #navigationUser,
 * .pkp_site_nav_toggle / .pkp_site_nav_menu (Default theme JS), #pkp_content_main.
 *}
{strip}
	{if $currentContext}
		{assign var="gcJournalName" value=$displayPageHeaderTitle|default:$currentContext->getLocalizedName()}
	{else}
		{assign var="gcJournalName" value=$siteTitle}
	{/if}
	{capture assign="homeUrl"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"} gc-theme{if $gcHeaderImage} gc-header--image{/if}" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		<header class="pkp_structure_head gc-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			{* Top bar (1.0.7): ISSN + contact · languages · user menu *}
			<div class="gc-topbar">
				<div class="gc-container gc-topbar__inner">
					<p class="gc-topbar__info">
						{if $gcPrintIssn}<span class="gc-topbar__item">{translate key="plugins.themes.gcass.topbar.issnPrint" issn=$gcPrintIssn|escape}</span>{/if}
						{if $gcOnlineIssn}<span class="gc-topbar__item">{translate key="plugins.themes.gcass.topbar.issnOnline" issn=$gcOnlineIssn|escape}</span>{/if}
						{if $gcContactEmail}<a class="gc-topbar__item gc-topbar__mail" href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a>{/if}
					</p>
					<div class="gc-topbar__tools">
						{if $currentContext}
							{* Thaiszia 2.2.0: visible search field in the top bar *}
							<form class="thz-topsearch" action="{url page="search" op="search"}" method="get" role="search">
								<label class="pkp_screen_reader" for="thzTopSearch">{translate key="plugins.themes.gcass.search"}</label>
								<input id="thzTopSearch" type="search" name="query" placeholder="{translate|escape key="plugins.themes.gcass.searchPlaceholder"}">
								<button type="submit"><svg viewBox="0 0 24 24" width="16" height="16" aria-hidden="true" focusable="false"><circle cx="10.5" cy="10.5" r="6.75" fill="none" stroke="currentColor" stroke-width="2.2"/><path d="M15.5 15.5 21 21" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/></svg><span class="pkp_screen_reader">{translate key="plugins.themes.gcass.search"}</span></button>
							</form>
						{/if}
						{if $gcLanguages && count($gcLanguages) > 1}
							<nav class="gc-lang" aria-label="{translate|escape key="plugins.themes.gcass.languages"}">
								<ul>
									{foreach from=$gcLanguages item=gcLocaleName key=gcLocaleKey}
										<li>
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="setLocale" path=$gcLocaleKey source=$smarty.server.SERVER_NAME|cat:$smarty.server.REQUEST_URI}" lang="{$gcLocaleKey|replace:"_":"-"}" hreflang="{$gcLocaleKey|replace:"_":"-"}"{if $gcLocaleKey == $currentLocale} aria-current="true" class="is-current"{/if}>
												<span aria-hidden="true">{$gcLocaleKey|truncate:2:""|upper}</span>
												<span class="pkp_screen_reader">{$gcLocaleName|escape}</span>
											</a>
										</li>
									{/foreach}
								</ul>
							</nav>
						{/if}
						<div class="pkp_navigation_user_wrapper" id="navigationUserWrapper">
							{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user" liClass="profile"}
						</div>
					</div>
				</div>
			</div>

			{* Thaiszia 2.2.0: brand row (logo + menu + search) is rendered under the banner *}
			{capture assign="thzBrandbar"}
			{* Brand row (1.0.7): logo left · primary navigation and search right *}
			{capture assign="primaryMenu"}
				{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary" path="frontend/components/gcPrimaryMenu.tpl"}
			{/capture}
			<div class="gc-brandbar gc-navbar">
				<div class="gc-container gc-brandbar__inner gc-navbar__inner">
					<div class="pkp_site_name_wrapper">
						{if !$requestedPage || $requestedPage === 'index'}
							<h1 class="pkp_screen_reader">{$gcJournalName|escape}</h1>
						{/if}
						<div class="pkp_site_name gc-has-logo">
							{if $gcHasLogo}
								<a href="{$homeUrl}" class="gc-brand{if $gcLogoOnly} gc-brand--logo-only{/if}">
									<img class="gc-brand__logo" src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}"{if $displayPageHeaderLogo.width} width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}"{/if} alt="{if $gcLogoOnly}{$displayPageHeaderLogo.altText|default:$gcJournalName|escape}{/if}">
									{if !$gcLogoOnly}<span class="is_text gc-brand__title">{$gcJournalName|escape}</span>{/if}
								</a>
							{else}
								{* 2.5.0: Botanical Garden logo at the end of the menu row *}
								<a href="https://www.upjs.sk/pracoviska/botanicka-zahrada/" class="gc-brand gc-brand--logo-only thz-brand-bz" target="_blank" rel="noopener">
									<img class="gc-brand__logo" src="{$gcThemeUrl}/images/logo-bz-light.png" width="527" height="120" alt="{if $gcLang == 'en'}Botanical Garden, Pavol Jozef Šafárik University in Košice{else}Botanická záhrada Univerzity Pavla Jozefa Šafárika v Košiciach{/if}">
								</a>
							{/if}
						</div>
					</div>
					<button class="pkp_site_nav_toggle gc-menu-toggle" type="button" aria-controls="gcSiteNav" aria-expanded="false">
						<span class="gc-menu-toggle__icon" aria-hidden="true"></span>
						<span class="gc-menu-toggle__label">{translate key="plugins.themes.gcass.menu"}</span>
					</button>
					<nav class="pkp_site_nav_menu gc-nav" id="gcSiteNav" aria-label="{translate|escape key="common.navigation.site"}">
						<a id="siteNav"></a>
						<div class="pkp_navigation_primary_row">
							<div class="pkp_navigation_primary_wrapper">
								{$primaryMenu}
							</div>
						</div>
					</nav>
				</div>
			</div>

			{/capture}

			{* Banner (1.0.7): map from the journal cover. Home page: journal panel + submit-manuscript circle, then indexing strip. Other pages: narrow map band. *}
			{if (!$requestedPage || $requestedPage === 'index') && $currentContext}
				<div class="gc-masthead gc-hero">
					<div class="gc-container gc-hero__inner">
						<div class="gc-hero__panel">
							<p class="gc-hero__kicker">{translate key="plugins.themes.gcass.hero.kicker"}</p>
							<a class="thz-hero__logo" href="{$homeUrl}"><img src="{$gcThemeUrl}/images/gc-logo-light.png" width="542" height="180" alt="{$gcJournalName|escape}"></a>
							<p class="gc-hero__title">{$gcJournalName|escape}</p>
							{if $gcSubtitle}<p class="gc-hero__text">{$gcSubtitle|escape}</p>{/if}
						</div>
						{* 1.1.1: circle = call to submit a manuscript (instead of current issue) *}
						{* Thaiszia 2.0.0: the circle is a herbarium sheet (tape, sprig, label) *}
						<a class="gc-hero__badge gc-hero__badge--submit thz-sheet-badge" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}">
							<span class="thz-sheet-back" aria-hidden="true"><span class="thz-sheet-badge__tape thz-sheet-badge__tape--l"></span><svg viewBox="0 0 120 160" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M60 156 C58 120 62 90 58 58 C56 40 60 26 62 14"/><circle cx="62" cy="12" r="6"/><path d="M62 6 L62 1 M56 9 L52 6 M68 9 L72 6 M56 15 L52 18 M68 15 L72 18"/><path d="M59 128 C44 122 34 110 30 96 C44 98 54 108 59 128 Z M60 106 C76 100 86 88 90 74 C76 76 66 86 60 106 Z M58 84 C46 78 40 68 38 56 C50 60 56 70 58 84 Z M59 62 C70 58 76 50 79 40 C69 42 62 50 59 62 Z"/><path d="M59 128 L36 100 M60 106 L84 78 M58 84 L42 60 M59 62 L76 44" stroke-width="1"/></svg><img class="thz-sheet-back__round" src="{$gcThemeUrl}/images/logo-bz-round-{if $gcLang == 'en'}en{else}sk{/if}.png" width="186" height="186" alt=""></span><span class="thz-sheet-badge__tape thz-sheet-badge__tape--l" aria-hidden="true"></span><span class="thz-sheet-badge__tape thz-sheet-badge__tape--r" aria-hidden="true"></span>
							<svg class="thz-sheet-badge__plant" viewBox="160 30 210 430" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" aria-hidden="true" focusable="false"><path d="M260 455 C258 380 250 300 262 210 C270 150 268 100 262 40" stroke-width="3.2"/><path d="M262 360 C230 350 200 330 170 300 M262 360 C292 352 322 334 352 306 M261 290 C232 280 206 262 182 236 M261 290 C290 282 316 266 340 240 M263 225 C240 216 220 200 202 178 M263 225 C286 218 306 204 324 182 M265 165 C248 158 234 146 222 130 M265 165 C282 159 296 148 308 132 M264 110 C252 104 244 96 236 84 M264 110 C276 105 286 96 294 84"/></svg>
							<span class="gc-hero__num">{translate key="plugins.themes.gcass.hero.submitTitle"}</span>
							<span class="gc-hero__line" aria-hidden="true"></span>
							<span class="gc-hero__go">{translate key="plugins.themes.gcass.hero.submitGo"} <span aria-hidden="true">→</span></span>
						</a>
					</div>
				</div>
				{if $gcIndexing}
					<div class="gc-indexing">
						<div class="gc-container gc-indexing__inner">
							<p class="gc-indexing__label">{translate key="plugins.themes.gcass.indexing.label"}</p>
							<ul class="gc-indexing__list">
								{foreach from=$gcIndexing item=gcIdx}
									<li class="gc-indexing__item{if $gcIdx.highlight} gc-indexing__item--metric{/if}">
										<a href="{$gcIdx.url|escape}" target="_blank" rel="noopener">
											<span class="gc-indexing__name">{$gcIdx.label|escape}</span>
											<span class="gc-indexing__note">{if $gcIdx.noteKey}{translate key=$gcIdx.noteKey year=$gcIdx.note|escape}{else}{$gcIdx.note|escape}{/if}</span>
										</a>
									</li>
								{/foreach}
							</ul>
						</div>
					</div>
				{/if}
				{* 2.3.0: menu under the indexing strip *}
				{$thzBrandbar}
			{else}
				<div class="gc-masthead gc-band"><div class="gc-container thz-band__inner"><a class="thz-band__brand" href="{$homeUrl}"><img src="{$gcThemeUrl}/images/gc-logo-light.png" width="542" height="180" alt="{$gcJournalName|escape}"></a></div></div>
				{$thzBrandbar}
			{/if}
		</header><!-- .pkp_structure_head -->

		{* Wrapper for page content and sidebars *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		{* 2.8.0: inner pages always get the right column (journal menu + journal facts) *}
		{if !$isFullWidth && $requestedPage && $requestedPage != 'index'}{assign var=hasSidebar value=1}{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
