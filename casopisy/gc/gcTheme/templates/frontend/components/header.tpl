{**
 * plugins/themes/gcassTheme/templates/frontend/components/header.tpl
 *
 * Geographia Cassoviensis – site header (overrides lib/pkp/templates/frontend/components/header.tpl).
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
								<a href="{$homeUrl}" class="gc-brand gc-brand--logo-only">
									<img class="gc-brand__logo" src="{$gcThemeUrl}/images/gc-logo.png" width="271" height="90" alt="{$gcJournalName|escape}">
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
					{if $currentContext}
						<div class="pkp_navigation_search_wrapper gc-search">
							<a href="{url page="search"}" class="pkp_search pkp_search_desktop gc-search__link">
								<svg class="gc-icon" viewBox="0 0 24 24" width="22" height="22" aria-hidden="true" focusable="false"><circle cx="10.5" cy="10.5" r="6.75" fill="none" stroke="currentColor" stroke-width="2"/><path d="M15.5 15.5 21 21" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
								<span class="pkp_screen_reader">{translate key="plugins.themes.gcass.search"}</span>
							</a>
						</div>
					{/if}
				</div>
			</div>

			{* Banner (1.0.7): map from the journal cover. Home page: journal panel + submit-manuscript circle, then indexing strip. Other pages: narrow map band. *}
			{if (!$requestedPage || $requestedPage === 'index') && $currentContext}
				<div class="gc-masthead gc-hero">
					<div class="gc-container gc-hero__inner">
						<div class="gc-hero__panel">
							<p class="gc-hero__kicker">{translate key="plugins.themes.gcass.hero.kicker"}</p>
							<p class="gc-hero__title">{$gcJournalName|escape}</p>
							{if $gcSubtitle}<p class="gc-hero__text">{$gcSubtitle|escape}</p>{/if}
						</div>
						{* 1.1.1: circle = call to submit a manuscript (instead of current issue) *}
						<a class="gc-hero__badge gc-hero__badge--submit" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}">
							<span class="gc-hero__vol">{translate key="plugins.themes.gcass.hero.submitKicker"}</span>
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
			{else}
				<div class="gc-masthead gc-band" aria-hidden="true"></div>
			{/if}
		</header><!-- .pkp_structure_head -->

		{* Wrapper for page content and sidebars *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
