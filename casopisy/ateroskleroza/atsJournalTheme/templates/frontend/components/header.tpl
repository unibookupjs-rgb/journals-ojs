{**
 * plugins/themes/atsJournalTheme/templates/frontend/components/header.tpl
 *
 * Ateroskleróza site header (overrides lib/pkp/templates/frontend/components/header.tpl).
 * All pages: top bar · masthead (logo, name, subtitle, ISSN) · menu. Home page also: plum banner
 * (lead text, buttons, journal facts, arterial tree) · databases.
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
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"} gc-theme ats" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		<header class="pkp_structure_head gc-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			{* Top bar (1.0.7): ISSN + contact · languages · user menu *}
			<div class="gc-topbar">
				<div class="gc-container gc-topbar__inner">
					<p class="gc-topbar__info">
						{if $gcPrintIssn}<span class="gc-topbar__item">{translate key="plugins.themes.gcass.topbar.issnPrint" issn=$gcPrintIssn|escape}</span>{/if}
						{if $gcOnlineIssn}<span class="gc-topbar__item">ISSN {$gcOnlineIssn|escape}</span>{/if}
						{if $gcContactEmail}<a class="gc-topbar__item gc-topbar__mail" href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a>{/if}
					</p>
					<div class="gc-topbar__tools">
						{if $currentContext}
							
							<form class="ats-search" action="{url page="search" op="search"}" method="get" role="search">
								<label class="pkp_screen_reader" for="atsSearch">{translate key="plugins.themes.gcass.search"}</label>
								<input id="atsSearch" type="search" name="query" placeholder="{translate|escape key="plugins.themes.gcass.searchPlaceholder"}">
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

			{assign var="atsIsHome" value=false}
			{if (!$requestedPage || $requestedPage === 'index') && $currentContext}{assign var="atsIsHome" value=true}{/if}
			{capture assign="primaryMenu"}
				{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary" path="frontend/components/gcPrimaryMenu.tpl"}
			{/capture}

			{* masthead: logo, journal name, subtitle, ISSN (all pages) *}
			<div class="ats-mast">
				<div class="gc-container ats-mast__inner">
					<a class="ats-mast__logo" href="{$homeUrl}" aria-hidden="true" tabindex="-1"><img src="{$gcThemeUrl}/images/logo.svg" width="72" height="72" alt=""></a>
					<div class="ats-mast__name">
						<{if $atsIsHome}h1{else}p{/if} class="ats-mast__title"><a href="{$homeUrl}">{$gcJournalName|escape}</a></{if $atsIsHome}h1{else}p{/if}>
						<p class="ats-mast__sub">{translate key="plugins.themes.atsJournal.tagline"}</p>
					</div>
					<p class="ats-mast__meta">{translate key="plugins.themes.atsJournal.since"}{if $gcPrintIssn}<br>ISSN <strong>{$gcPrintIssn|escape}</strong>{/if}</p>
				</div>
			</div>

			<div class="ats-nav">
				<div class="gc-container ats-nav__inner">
					<button class="pkp_site_nav_toggle ats-nav__toggle gc-menu-toggle" type="button" aria-controls="gcSiteNav" aria-expanded="false">{translate key="plugins.themes.gcass.menu"}</button>
					<nav class="pkp_site_nav_menu ats-nav__menu" id="gcSiteNav" aria-label="{translate|escape key="common.navigation.site"}">
						<a id="siteNav"></a>
						{$primaryMenu}
					</nav>
				</div>
			</div>

			{if $atsIsHome}
				<div class="ats-hero">
					<div class="gc-container ats-hero__inner">
						<div class="ats-hero__text">
							<p class="ats-hero__kicker">{translate key="plugins.themes.atsJournal.kicker"}</p>
							<p class="ats-hero__lead">{translate key="plugins.themes.atsJournal.lead"}</p>
							<p class="ats-hero__desc">{translate key="plugins.themes.atsJournal.leadText"}</p>
							<p class="ats-hero__btns"><a class="ats-btn ats-btn--gold" href="{url page="zasielanie-prispevku"}">{translate key="plugins.themes.atsJournal.submit"}</a> <a class="ats-btn ats-btn--ghost" href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.home.guidelines"}</a></p>
						</div>
						<dl class="ats-facts">
							{foreach from=['freq','since','publisher','guarantor'] item=atsFact}
								<div><dt>{translate key="plugins.themes.atsJournal.fact.`$atsFact`"}</dt><dd>{translate key="plugins.themes.atsJournal.fact.`$atsFact`.note"}</dd></div>
							{/foreach}
						</dl>
					</div>
				</div>
				{if $gcIndexing}
					<div class="ats-idx">
						<div class="gc-container ats-idx__inner">
							<p class="ats-idx__label">{translate key="plugins.themes.atsJournal.indexing"}</p>
							<ul class="ats-idx__list">
								{foreach from=$gcIndexing item=gcIdx}
									<li>{if $gcIdx.url}<a href="{$gcIdx.url|escape}" target="_blank" rel="noopener">{$gcIdx.label|escape}</a>{else}<span>{$gcIdx.label|escape}</span>{/if}</li>
								{/foreach}
							</ul>
						</div>
					</div>
				{/if}
			{/if}
		</header><!-- .pkp_structure_head -->

		{* Wrapper for page content and sidebars *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		{* inner pages always get the section menu *}
		{if !$isFullWidth && $requestedPage && $requestedPage != 'index'}{assign var=hasSidebar value=1}{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
