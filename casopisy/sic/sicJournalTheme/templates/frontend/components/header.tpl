{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/header.tpl
 *
 * SIC site header (overrides lib/pkp/templates/frontend/components/header.tpl).
 * Home page: top bar · banner (journal name, facade drawing, submission card with the seal of the
 * Faculty of Law) · databases · menu. Other pages: top bar · low banner · menu.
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
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"} gc-theme sic" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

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
							
							<form class="sic-search" action="{url page="search" op="search"}" method="get" role="search">
								<label class="pkp_screen_reader" for="sicSearch">{translate key="plugins.themes.gcass.search"}</label>
								<input id="sicSearch" type="search" name="query" placeholder="{translate|escape key="plugins.themes.gcass.searchPlaceholder"}">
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

			{assign var="sicIsHome" value=false}
			{if (!$requestedPage || $requestedPage === 'index') && $currentContext}{assign var="sicIsHome" value=true}{/if}
			{capture assign="primaryMenu"}
				{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary" path="frontend/components/gcPrimaryMenu.tpl"}
			{/capture}

			<div class="sic-hero{if $sicIsHome} sic-hero--home{/if}">
				<div class="gc-container sic-hero__inner">
					<div class="sic-hero__name">
						{if $sicIsHome}<p class="sic-hero__kicker">{translate key="plugins.themes.sicJournal.kicker"}</p>{/if}
						<{if $sicIsHome}h1{else}p{/if} class="sic-hero__title">
							<a href="{$homeUrl}"><span>STUDIA IURIDICA</span> <em>Cassoviensia</em></a>
						</{if $sicIsHome}h1{else}p{/if}>
						<p class="sic-hero__sub">{if $sicIsHome}{translate key="plugins.themes.sicJournal.publishedBy"}{else}{translate key="plugins.themes.sicJournal.tagline"}{/if}</p>
					</div>
					{if $sicIsHome}
						<div class="sic-card">
							<a class="sic-card__seal" href="http://www.pravo.upjs.sk"><img src="{$gcThemeUrl}/images/pecat-pravf.png" width="148" height="148" alt="{translate|escape key="plugins.themes.sicJournal.faculty"}"></a>
							<p class="sic-card__title">{translate key="plugins.themes.sicJournal.card.title"}</p>
							<p class="sic-card__text">{translate key="plugins.themes.sicJournal.card.text"}</p>
							<a class="sic-btn sic-btn--fill" href="{url page="zasielanie-prispevku"}">{translate key="plugins.themes.sicJournal.submit"} <span aria-hidden="true">→</span></a>
						</div>
					{else}
						<a class="sic-hero__seal" href="http://www.pravo.upjs.sk"><img src="{$gcThemeUrl}/images/pecat-pravf.png" width="124" height="124" alt="{translate|escape key="plugins.themes.sicJournal.faculty"}"></a>
					{/if}
				</div>
			</div>

			{if $sicIsHome && $gcIndexing}
				<div class="sic-idx">
					<div class="gc-container sic-idx__inner">
						<p class="sic-idx__label">{translate key="plugins.themes.sicJournal.indexing"}</p>
						<ul class="sic-idx__list">
							{foreach from=$gcIndexing item=gcIdx}
								<li{if $gcIdx.highlight} class="is-main"{/if}><a href="{$gcIdx.url|escape}" target="_blank" rel="noopener"><span class="sic-idx__name">{$gcIdx.label|escape}</span><span class="sic-idx__note">{translate key="plugins.themes.gcass.indexing.since" year=$gcIdx.note|escape}</span></a></li>
							{/foreach}
						</ul>
					</div>
				</div>
			{/if}

			<div class="sic-nav">
				<div class="gc-container sic-nav__inner">
					<button class="pkp_site_nav_toggle sic-nav__toggle gc-menu-toggle" type="button" aria-controls="gcSiteNav" aria-expanded="false">{translate key="plugins.themes.gcass.menu"}</button>
					<nav class="pkp_site_nav_menu sic-nav__menu" id="gcSiteNav" aria-label="{translate|escape key="common.navigation.site"}">
						<a id="siteNav"></a>
						{$primaryMenu}
					</nav>
				</div>
			</div>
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
