{**
 * plugins/themes/gc2/templates/frontend/components/header.tpl
 * GC2: upravená kópia hlavičky OJS 3.5.0 (horná lišta, jazyky, mapový pás, kruh aktuálneho čísla).
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @brief Common frontend site header.
 *
 * @uses $isFullWidth bool Should this page be displayed without sidebars? This
 *       represents a page-level override, and doesn't indicate whether or not
 *       sidebars have been configured for thesite.
 *}
{strip}
	{* Determine whether a logo or title string is being displayed *}
	{assign var="showingLogo" value=true}
	{if !$displayPageHeaderLogo}
		{assign var="showingLogo" value=false}
	{/if}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}{if $showingLogo} has_site_logo{/if}" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		{* Header *}
		<header class="pkp_structure_head" id="headerNavigationContainer" role="banner">
			{* Skip to content nav links *}
			{include file="frontend/components/skipLinks.tpl"}
			{* GC2: horná lišta – ISSN, kontakt, jazyky *}
			{assign var="gc2Lang" value=$currentLocale|truncate:2:""}
			<div class="gc2-topbar">
				<div class="gc2-wrap">
					<div class="gc2-topbar__info">
						{if $currentContext}
							{if $currentContext->getData('printIssn')}<span>ISSN {$currentContext->getData('printIssn')|escape} (print)</span>{/if}
							{if $currentContext->getData('onlineIssn')}<span>ISSN {$currentContext->getData('onlineIssn')|escape} (online)</span>{/if}
							{if $currentContext->getData('contactEmail')}<span class="gc2-topbar__mail">{$currentContext->getData('contactEmail')|escape}</span>{/if}
						{/if}
					</div>
					{if $gc2Locales && $gc2Locales|@count > 1}
						<ul class="gc2-lang" aria-label="{translate|escape key="common.language"}">
							{foreach from=$gc2Locales item=localeName key=localeKey}
								<li{if $localeKey == $currentLocale} class="current"{/if} lang="{$localeKey|replace:"_":"-"}">
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="setLocale" path=$localeKey source=$smarty.server.SERVER_NAME|cat:$smarty.server.REQUEST_URI}" title="{$localeName|escape}">{$localeKey|truncate:2:""|upper}</a>
								</li>
							{/foreach}
						</ul>
					{/if}
				</div>
			</div>


			<div class="pkp_head_wrapper">

				<div class="pkp_site_name_wrapper">
					<button class="pkp_site_nav_toggle">
						<span>Open Menu</span>
					</button>
					{if !$requestedPage || $requestedPage === 'index'}
						<h1 class="pkp_screen_reader">
							{if $currentContext}
								{$displayPageHeaderTitle|escape}
							{else}
								{$siteTitle|escape}
							{/if}
						</h1>
					{/if}
					<div class="pkp_site_name">
					{capture assign="homeUrl"}
						{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}
					{/capture}
					{if $displayPageHeaderLogo}
						<a href="{$homeUrl}" class="is_img">
							<img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}" {if $displayPageHeaderLogo.altText != ''}alt="{$displayPageHeaderLogo.altText|escape}"{/if} />
						</a>
					{elseif $gc2ThemeUrl}
						<a href="{$homeUrl}" class="is_img gc2-logo-default">
							<img src="{$gc2ThemeUrl}/images/gc-logo.png" alt="{$displayPageHeaderTitle|escape}" width="271" height="90" />
						</a>
					{elseif $displayPageHeaderTitle}
						<a href="{$homeUrl}" class="is_text">{$displayPageHeaderTitle|escape}</a>
					{else}
						<a href="{$homeUrl}" class="is_img">
							<img src="{$baseUrl}/templates/images/structure/logo.png" alt="{$applicationName|escape}" title="{$applicationName|escape}" width="180" height="90" />
						</a>
					{/if}
					</div>
				</div>

				{capture assign="primaryMenu"}
					{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary"}
				{/capture}

				<nav class="pkp_site_nav_menu" aria-label="{translate|escape key="common.navigation.site"}">
					<a id="siteNav"></a>
					<div class="pkp_navigation_primary_row">
						<div class="pkp_navigation_primary_wrapper">
							{* Primary navigation menu for current application *}
							{$primaryMenu}

							{* Search form *}
							{if $currentContext && $requestedPage !== 'search'}
								<div class="pkp_navigation_search_wrapper">
									<a href="{url page="search"}" class="pkp_search pkp_search_desktop">
										<span class="fa fa-search" aria-hidden="true"></span>
										{translate key="common.search"}
									</a>
								</div>
							{/if}
						</div>
					</div>
					<div class="pkp_navigation_user_wrapper" id="navigationUserWrapper">
						{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user" liClass="profile"}
					</div>
				</nav>
			</div><!-- .pkp_head_wrapper -->
			{* GC2: mapový pás – na domovskej stránke s panelom a kruhom aktuálneho čísla *}
			{if (!$requestedPage || $requestedPage === 'index') && $currentContext}
				<div class="gc2-hero">
					<div class="gc2-wrap gc2-hero__inner">
						<div class="gc2-hero__panel">
							<p class="gc2-hero__kicker">{if $gc2Lang == 'en'}Peer-reviewed scientific journal · since 2007{elseif $gc2Lang == 'cs'}Recenzovaný vědecký časopis · od roku 2007{else}Recenzovaný vedecký časopis · od roku 2007{/if}</p>
							<p class="gc2-hero__title">{$currentContext->getLocalizedName()|escape}</p>
							<p class="gc2-hero__text">{if $gc2Lang == 'en'}Original and current research results in geography and related disciplines. Published twice a year in print and with free online access.{elseif $gc2Lang == 'cs'}Původní a aktuální výsledky výzkumu z geografie a příbuzných oborů. Vychází dvakrát ročně v tištěné podobě i s volným elektronickým přístupem.{else}Pôvodné a aktuálne výsledky výskumu z geografie a príbuzných disciplín. Vychádza dvakrát ročne v tlačenej podobe aj s voľným elektronickým prístupom.{/if}</p>
						</div>
						{if $issue}
							<a class="gc2-hero__badge" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}">
								<span class="gc2-hero__vol">{if $gc2Lang == 'en'}Volume{else}Ročník{/if} {if $gc2VolumeRoman}{$gc2VolumeRoman}{else}{$issue->getVolume()|escape}{/if}</span>
								<span class="gc2-hero__num">{$issue->getNumber()|escape} · {$issue->getYear()|escape}</span>
								<span class="gc2-hero__line"></span>
								<span class="gc2-hero__cur">{if $gc2Lang == 'en'}Current issue{elseif $gc2Lang == 'cs'}Aktuální číslo{else}Aktuálne číslo{/if}</span>
								<span class="gc2-hero__go">{if $gc2Lang == 'en'}Table of contents{else}Obsah čísla{/if} →</span>
							</a>
						{/if}
					</div>
				</div>
				<div class="gc2-index">
					<div class="gc2-wrap gc2-index__inner">
						<span class="gc2-index__label">{if $gc2Lang == 'en'}Indexing &amp; metrics{elseif $gc2Lang == 'cs'}Indexace a hodnocení{else}Indexácia a hodnotenie{/if}</span>
						<span class="gc2-index__item gc2-index__item--q"><b>JIF Q3 · JCI Q3</b><small>Journal Citation Reports 2025</small></span>
						<span class="gc2-index__item"><b>Scopus</b><small>{if $gc2Lang == 'en'}since{else}od roku{/if} 2016</small></span>
						<span class="gc2-index__item"><b>Web of Science · ESCI</b><small>Clarivate, {if $gc2Lang == 'en'}since{else}od roku{/if} 2017</small></span>
						<span class="gc2-index__item"><b>ERIH PLUS</b><small>{if $gc2Lang == 'en'}since{else}od roku{/if} 2016</small></span>
					</div>
				</div>
			{else}
				<div class="gc2-band" aria-hidden="true"></div>
			{/if}

		</header><!-- .pkp_structure_head -->

		{* Wrapper for page content and sidebars *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
