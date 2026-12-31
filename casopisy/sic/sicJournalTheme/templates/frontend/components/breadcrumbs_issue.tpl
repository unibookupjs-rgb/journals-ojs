{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/breadcrumbs_issue.tpl
 *
 * Copy of templates/frontend/components/breadcrumbs_issue.tpl with the theme's
 * localized "Home" / "Archive" labels (Slovak core strings are empty in 3.5.0-5).
 *
 * @uses $currentTitle string
 * @uses $currentTitleKey string
 *}
<nav class="cmp_breadcrumbs" role="navigation" aria-label="{translate key="navigation.breadcrumbLabel"}">
	<ol>
		<li>
			<a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">
				{translate key="plugins.themes.gcass.home"}
			</a>
			<span class="separator" aria-hidden="true">{translate key="navigation.breadcrumbSeparator"}</span>
		</li>
		<li>
			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">
				{translate key="plugins.themes.gcass.archive"}
			</a>
			<span class="separator" aria-hidden="true">{translate key="navigation.breadcrumbSeparator"}</span>
		</li>
		<li class="current" aria-current="page">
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
