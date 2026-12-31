{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/breadcrumbs_article.tpl
 *
 * Breadcrumbs on the article page: Home / Archive / 20(1) / Article
 * (overrides templates/frontend/components/breadcrumbs_article.tpl).
 *}
<nav class="cmp_breadcrumbs" role="navigation" aria-label="{translate key="navigation.breadcrumbLabel"}">
	<ol>
		<li>
			<a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">{translate key="plugins.themes.gcass.home"}</a>
			<span class="separator" aria-hidden="true">{translate key="navigation.breadcrumbSeparator"}</span>
		</li>
		<li>
			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">{translate key="plugins.themes.gcass.archive"}</a>
			<span class="separator" aria-hidden="true">{translate key="navigation.breadcrumbSeparator"}</span>
		</li>
		{if $issue}
			<li>
				<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}" title="{$issue->getIssueIdentification()|escape}">
					{if $issue->getVolume() && $issue->getNumber()}{$issue->getVolume()|escape}({$issue->getNumber()|escape}){else}{$issue->getIssueIdentification()|escape}{/if}
				</a>
				<span class="separator" aria-hidden="true">{translate key="navigation.breadcrumbSeparator"}</span>
			</li>
		{/if}
		<li class="current" aria-current="page">
			<span>{translate key="plugins.themes.gcass.article"}</span>
		</li>
	</ol>
</nav>
