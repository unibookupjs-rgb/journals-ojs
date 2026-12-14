{**
 * plugins/themes/upjsPortalTheme/templates/frontend/components/header.tpl
 *
 * Portál vedeckých časopisov UPJŠ – header of all portal (site-level) pages.
 * Overrides lib/pkp/templates/frontend/components/header.tpl.
 * Structure: gold top bar (publisher · languages · user menu) · white bar (logo + portal name · primary menu).
 * Keeps the native IDs/classes used by OJS: skip links, #siteNav, #navigationPrimary, #navigationUser,
 * .pkp_site_nav_toggle / .pkp_site_nav_menu (Default theme JS), #pkp_content_main.
 *}
{strip}
	{if $currentContext}
		{assign var="upSiteName" value=$displayPageHeaderTitle|default:$currentContext->getLocalizedName()}
	{else}
		{assign var="upSiteName" value=$siteTitle}
	{/if}
	{capture assign="homeUrl"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"} up-theme" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		<header class="pkp_structure_head up-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			{* Gold top bar *}
			<div class="up-topbar">
				<div class="up-container up-topbar__inner">
					<p class="up-topbar__org">{$upTopbarText|escape}</p>
					<div class="up-topbar__tools">
						{if $upLanguages && count($upLanguages) > 1}
							<nav class="up-lang" aria-label="{translate|escape key="plugins.themes.upjsPortal.languages"}">
								<ul>
									{foreach from=$upLanguages item=upLocaleName key=upLocaleKey name=upLangs}
										<li>
											{if !$smarty.foreach.upLangs.first}<span class="up-lang__sep" aria-hidden="true">|</span>{/if}
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="setLocale" path=$upLocaleKey source=$smarty.server.SERVER_NAME|cat:$smarty.server.REQUEST_URI}" lang="{$upLocaleKey|replace:"_":"-"}" hreflang="{$upLocaleKey|replace:"_":"-"}"{if $upLocaleKey == $currentLocale} aria-current="true" class="is-current"{/if}>
												<span aria-hidden="true">{$upLocaleKey|truncate:2:""|upper}</span>
												<span class="pkp_screen_reader">{$upLocaleName|escape}</span>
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

			{* White bar: logo + portal name, primary navigation *}
			{capture assign="primaryMenu"}
				{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary"}
			{/capture}
			<div class="up-navbar">
				<div class="up-container up-navbar__inner">
					<div class="pkp_site_name_wrapper up-brand-wrap">
						{if (!$requestedPage || $requestedPage === 'index') && $currentContext}
							<h1 class="pkp_screen_reader">{$upSiteName|escape}</h1>
						{/if}
						<div class="pkp_site_name">
							<a href="{$homeUrl}" class="up-brand">
								{if $upHasLogo}
									<img class="up-brand__logo" src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}"{if $displayPageHeaderLogo.width} width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}"{/if} alt="{$displayPageHeaderLogo.altText|default:$upSiteName|escape}">
								{else}
									<img class="up-brand__logo" src="{$upDefaultLogoUrl}" width="184" height="42" alt="{translate|escape key="plugins.themes.upjsPortal.default.heroTitle"}">
								{/if}
								<span class="up-brand__sep" aria-hidden="true"></span>
								<span class="up-brand__name">{$upPortalName|escape}</span>
							</a>
						</div>
					</div>
					<button class="pkp_site_nav_toggle up-menu-toggle" type="button" aria-controls="upSiteNav" aria-expanded="false">
						<span class="up-menu-toggle__icon" aria-hidden="true"></span>
						<span class="up-menu-toggle__label">{translate key="plugins.themes.upjsPortal.menu"}</span>
					</button>
					<nav class="pkp_site_nav_menu up-nav" id="upSiteNav" aria-label="{translate|escape key="common.navigation.site"}">
						<a id="siteNav"></a>
						<div class="pkp_navigation_primary_row">
							<div class="pkp_navigation_primary_wrapper">
								{$primaryMenu}
							</div>
						</div>
					</nav>
				</div>
			</div>
		</header><!-- .pkp_structure_head -->

		{* Wrapper for page content and sidebars *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}{if $requestedPage == 'index' || !$requestedPage} up-content--home{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
