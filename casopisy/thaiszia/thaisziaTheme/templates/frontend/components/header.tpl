{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/header.tpl
 *
 * Thaiszia – site header (overrides lib/pkp/templates/frontend/components/header.tpl, OJS 3.5.0-5).
 * White top bar (ISSN, DOI prefix, languages, user menu) · dark masthead (journal name, subtitle, logos)
 * · green navigation row (primary menu, search, portal link). Home page: scope + specimen sheet and
 * facts strip. Keeps the native OJS hooks/IDs: skip links, #siteNav, #navigationPrimary, #navigationUser,
 * .pkp_site_nav_toggle / .pkp_site_nav_menu (Default theme JS), #pkp_content_main.
 *}
{strip}
	{if $currentContext}
		{assign var="thzJournalName" value=$displayPageHeaderTitle|default:$currentContext->getLocalizedName()}
	{else}
		{assign var="thzJournalName" value=$siteTitle}
	{/if}
	{capture assign="homeUrl"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"} thz-theme" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		<header class="pkp_structure_head thz-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			{* White top bar *}
			<div class="thz-topbar">
				<div class="thz-wrap thz-topbar__inner">
					<p class="thz-topbar__info">
						{if $thzPrintIssn}<span>ISSN {$thzPrintIssn|escape} ({translate key="plugins.themes.thaiszia.print"})</span>{/if}
						{if $thzOnlineIssn}<span>ISSN {$thzOnlineIssn|escape} (online)</span>{/if}
						{if $thzDoiPrefix}<span>{translate key="plugins.themes.thaiszia.doiPrefix"} {$thzDoiPrefix|escape}</span>{/if}
					</p>
					<div class="thz-topbar__tools">
						{if $thzLanguages && count($thzLanguages) > 1}
							<nav class="thz-lang" aria-label="{translate|escape key="plugins.themes.thaiszia.languages"}">
								<ul>
									{foreach from=$thzLanguages item=thzLocaleName key=thzLocaleKey}
										<li>
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="setLocale" path=$thzLocaleKey source=$smarty.server.SERVER_NAME|cat:$smarty.server.REQUEST_URI}" lang="{$thzLocaleKey|replace:"_":"-"}" hreflang="{$thzLocaleKey|replace:"_":"-"}"{if $thzLocaleKey == $currentLocale} aria-current="true" class="is-current"{/if}>
												<span aria-hidden="true">{$thzLocaleKey|truncate:2:""|upper}</span>
												<span class="pkp_screen_reader">{$thzLocaleName|escape}</span>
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

			{* Dark masthead *}
			<div class="thz-masthead">
				<svg class="thz-masthead__fern" viewBox="0 0 300 330" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true" focusable="false"><path d="M150 330 C146 240 156 130 150 10"/><path d="M150 270 C118 258 92 236 70 206 M150 270 C182 258 208 236 230 206 M150 205 C124 194 104 176 88 152 M150 205 C176 194 196 176 212 152 M150 145 C130 136 116 122 104 104 M150 145 C170 136 184 122 196 104 M151 90 C138 84 128 74 120 62 M151 90 C164 84 174 74 182 62"/></svg>
				<div class="thz-wrap thz-masthead__inner">
					<div class="pkp_site_name_wrapper thz-brand">
						{if !$requestedPage || $requestedPage === 'index'}
							<h1 class="pkp_screen_reader">{$thzJournalName|escape}</h1>
						{/if}
						<p class="thz-brand__kicker">{translate key="plugins.themes.thaiszia.kicker"}</p>
						<div class="pkp_site_name">
							<a href="{$homeUrl}" class="is_text thz-brand__title">{translate key="plugins.themes.thaiszia.title"}</a>
						</div>
						<p class="thz-brand__subtitle">{translate key="plugins.themes.thaiszia.subtitle"}</p>
						{if !$requestedPage || $requestedPage === 'index'}
							<p class="thz-brand__facts">
								<span>{translate key="plugins.themes.thaiszia.peerReviewed"}</span>
								<span>Open access</span>
								<span>{translate key="plugins.themes.thaiszia.twoIssues"}</span>
							</p>
						{/if}
					</div>
					<div class="thz-masthead__logos">
						{if $displayPageHeaderLogo}
							<a href="{$homeUrl}" class="thz-logo thz-logo--journal"><img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}"{if $displayPageHeaderLogo.width} width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}"{/if} alt="{$displayPageHeaderLogo.altText|default:$thzJournalName|escape}"></a>
						{/if}
						<a href="https://www.upjs.sk/" class="thz-logo thz-logo--upjs"><img src="{$thzThemeUrl}/images/{if $thzLang == 'sk'}logo-upjs-sk.png{else}logo-upjs-en.png{/if}" width="270" height="62" alt="{translate|escape key="plugins.themes.thaiszia.university"}"></a>
					</div>
				</div>
			</div>

			{* Navigation row *}
			{capture assign="primaryMenu"}
				{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary"}
			{/capture}
			<div class="thz-navrow">
				<div class="thz-wrap thz-navrow__inner">
					<button class="pkp_site_nav_toggle thz-menu-toggle" type="button">
						<span>{translate key="plugins.themes.thaiszia.menu"}</span>
					</button>
					<nav class="pkp_site_nav_menu thz-nav" aria-label="{translate|escape key="common.navigation.site"}">
						<a id="siteNav"></a>
						<div class="pkp_navigation_primary_row">
							<div class="pkp_navigation_primary_wrapper">
								{$primaryMenu}
							</div>
						</div>
					</nav>
					<div class="thz-navrow__tools">
						{if $currentContext && $requestedPage !== 'search'}
							<form class="thz-search" action="{url page="search" op="search"}" method="get" role="search">
								<label class="pkp_screen_reader" for="thzSearchQuery">{translate key="common.search"}</label>
								<label class="thz-search__icon" for="thzSearchQuery" aria-hidden="true"><svg viewBox="0 0 24 24" width="16" height="16" aria-hidden="true" focusable="false"><circle cx="10.5" cy="10.5" r="6.75" fill="none" stroke="currentColor" stroke-width="2"/><path d="M15.5 15.5 21 21" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg></label>
								<input type="search" id="thzSearchQuery" name="query" placeholder="{translate|escape key="plugins.themes.thaiszia.searchPlaceholder"}">
							</form>
						{/if}
						<a class="thz-portal" href="https://journals.upjs.sk/">{translate key="plugins.themes.thaiszia.portal"} <span aria-hidden="true">↗</span></a>
					</div>
				</div>
			</div>

			{if $thzIsHome}
				{* Home page: scope + specimen sheet *}
				<section class="thz-intro">
					<div class="thz-wrap thz-intro__inner">
						<div class="thz-intro__text">
							<p class="thz-kicker">{translate key="plugins.themes.thaiszia.home.scopeKicker"}</p>
							<h2 class="thz-intro__title">{$thzScopeTitle|strip_unsafe_html}</h2>
							<div class="thz-intro__body">
								{if $thzDescription}
									{$thzDescription|strip_unsafe_html}
								{else}
									<p>{translate key="plugins.themes.thaiszia.home.scopeText"}</p>
								{/if}
							</div>
							<p class="thz-buttons">
								<a class="thz-btn thz-btn--dark" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}">{translate key="plugins.themes.thaiszia.submit"}</a>
								{if $issue}<a class="thz-btn thz-btn--line" href="#homepageIssue">{translate key="plugins.themes.thaiszia.readCurrent"}</a>{/if}
							</p>
							<ul class="thz-tags">
								<li>{translate key="plugins.themes.thaiszia.tag.review"}</li>
								<li>DOI · Crossref</li>
								{if $thzLicence}<li>{$thzLicence|escape}</li>{/if}
								<li>{translate key="plugins.themes.thaiszia.tag.noFees"}</li>
							</ul>
						</div>
						<figure class="thz-sheet" aria-hidden="true">
							<span class="thz-sheet__tape thz-sheet__tape--l"></span><span class="thz-sheet__tape thz-sheet__tape--r"></span>
							<svg class="thz-sheet__plant" viewBox="40 20 520 450" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linecap="round" focusable="false">
								<path d="M260 455 C258 380 250 300 262 210 C270 150 268 100 262 40" stroke-width="2"/>
								<path d="M262 360 C230 350 200 330 170 300 M200 330 c-6 -12 -2 -22 8 -26 M185 316 c-8 -10 -6 -22 4 -26 M215 342 c-4 -12 2 -22 12 -24"/>
								<path d="M262 360 C292 352 322 334 352 306 M322 334 c6 -12 2 -22 -8 -26 M337 320 c8 -10 6 -22 -4 -26 M307 344 c4 -12 -2 -22 -12 -24"/>
								<path d="M261 290 C232 280 206 262 182 236 M206 262 c-6 -11 -2 -20 8 -24 M192 248 c-7 -10 -5 -20 4 -23 M222 273 c-4 -11 2 -20 11 -22"/>
								<path d="M261 290 C290 282 316 266 340 240 M316 266 c6 -11 2 -20 -8 -24 M330 252 c7 -10 5 -20 -4 -23 M300 276 c4 -11 -2 -20 -11 -22"/>
								<path d="M263 225 C240 216 220 200 202 178 M220 200 c-5 -10 -1 -18 7 -21 M209 189 c-6 -9 -4 -18 4 -20"/>
								<path d="M263 225 C286 218 306 204 324 182 M306 204 c5 -10 1 -18 -7 -21 M317 193 c6 -9 4 -18 -4 -20"/>
								<path d="M265 165 C248 158 234 146 222 130 M234 146 c-4 -8 0 -15 6 -17 M265 165 C282 159 296 148 308 132 M296 148 c4 -8 0 -15 -6 -17"/>
								<path d="M264 110 C252 104 244 96 236 84 M264 110 C276 105 286 96 294 84 M262 40 c-8 6 -10 16 -4 24 M262 40 c8 6 10 16 4 24"/>
								<path d="M262 455 c-20 4 -40 2 -56 -6 M262 455 c18 6 38 6 54 -2 M258 450 c-10 8 -14 14 -16 20" stroke-width="1"/>
							</svg>
							{if $issue && $thzFeatured}
								<figcaption class="thz-sheet__label">
									<span class="thz-sheet__label-head">{$issue->getIssueIdentification()|escape}</span>
									<span class="thz-sheet__label-title">{$thzFeatured.title|strip_unsafe_html}</span>
									<span>{$thzFeatured.authors|escape}{if $thzFeatured.pages}, {translate key="plugins.themes.thaiszia.pages"} {$thzFeatured.pages|escape}{/if}</span>
								</figcaption>
							{/if}
						</figure>
					</div>
				</section>

				{* Facts strip *}
				<section class="thz-facts" aria-label="{translate|escape key="plugins.themes.thaiszia.facts"}">
					<div class="thz-wrap thz-facts__inner">
						{if $thzVolume}<div class="thz-facts__item"><span class="thz-facts__n">{$thzVolume|escape}</span><span class="thz-facts__l">{translate key="plugins.themes.thaiszia.facts.volumes" year=$thzFirstYear|escape}</span></div>{/if}
						<div class="thz-facts__item"><span class="thz-facts__n">2</span><span class="thz-facts__l">{translate key="plugins.themes.thaiszia.facts.issues"}</span></div>
						{if $thzArticleCount}<div class="thz-facts__item"><span class="thz-facts__n">{$thzArticleCount|escape}</span><span class="thz-facts__l">{translate key="plugins.themes.thaiszia.facts.articles"}</span></div>{/if}
						{if $thzDoiPrefix}<div class="thz-facts__item"><span class="thz-facts__n">{$thzDoiPrefix|escape}</span><span class="thz-facts__l">{translate key="plugins.themes.thaiszia.facts.doi"}</span></div>{/if}
						{if $thzLicence}<div class="thz-facts__item"><span class="thz-facts__n">{$thzLicence|escape}</span><span class="thz-facts__l">{translate key="plugins.themes.thaiszia.facts.licence"}</span></div>{/if}
					</div>
				</section>
			{/if}
		</header><!-- .pkp_structure_head -->

		{* Wrapper for page content and sidebars *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
