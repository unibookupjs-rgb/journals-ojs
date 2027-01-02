{**
 * plugins/themes/atsJournalTheme/templates/frontend/components/breadcrumbs.tpl
 *
 * Copy of lib/pkp/templates/frontend/components/breadcrumbs.tpl.
 * Only change: localized "Home" label from the theme (the Slovak core
 * translation of common.homepageNavigationLabel is empty in OJS 3.5.0-5) and aria-hidden separator.
 *
 * @uses $currentTitle string The title to use for the current page.
 * @uses $currentTitleKey string Translation key for title of current page.
 *}
<nav class="cmp_breadcrumbs" role="navigation" aria-label="{translate key="navigation.breadcrumbLabel"}">
	<ol>
		<li>
			<a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">{translate key="plugins.themes.gcass.home"}</a>
			<span class="separator" aria-hidden="true">{translate key="navigation.breadcrumbSeparator"}</span>
		</li>
		<li class="current">
			<span aria-current="page">
				{if $currentTitleKey}
					{translate key=$currentTitleKey}
				{else}
					{$currentTitle|escape}
				{/if}
			</span>
		</li>
	</ol>
</nav>
