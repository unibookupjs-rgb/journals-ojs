{**
 * plugins/themes/sicJournalTheme/templates/frontend/objects/gcIssueArticles.tpl
 *
 * Articles of an issue as "Čl. 1, Čl. 2 …" across all sections. Sections whose authors are hidden in the
 * table of contents (Editorial) are not numbered; on the home page ($sicLimit) they are left out
 * and only the first $sicLimit articles are shown.
 * @uses $publishedSubmissions, $sicLimit, $gcArticleHeading
 *}
{assign var="sicNo" value=0}
<ul class="cmp_article_list articles sic-articles">
	{foreach from=$publishedSubmissions item=section}
		{foreach from=$section.articles item=article}
			{if $section.hideAuthor}
				{if $sicLimit}{continue}{/if}
				{assign var="sicLabel" value=""}
			{else}
				{assign var="sicNo" value=$sicNo+1}
				{if $sicLimit && $sicNo > $sicLimit}{break}{/if}
				{capture assign="sicLabel"}{translate key="plugins.themes.sicJournal.articleNo" no=$sicNo}{/capture}
			{/if}
			<li class="sic-articles__item">
				<span class="sic-articles__no">{$sicLabel}</span>
				{include file="frontend/objects/article_summary.tpl" heading=$gcArticleHeading}
			</li>
		{/foreach}
	{/foreach}
</ul>
