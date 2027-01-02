{**
 * plugins/themes/atsJournalTheme/templates/frontend/objects/gcIssueArticles.tpl
 *
 * Articles of an issue grouped by section (Úvodník, Pôvodné články, Kazuistiky …) without numbering.
 * On the home page ($atsLimit) only the first $atsLimit articles are shown, without section headings.
 * @uses $publishedSubmissions, $atsLimit, $gcArticleHeading
 *}
{assign var="atsNo" value=0}
{if $atsLimit}
	<ul class="cmp_article_list articles ats-articles">
		{foreach from=$publishedSubmissions item=section}
			{foreach from=$section.articles item=article}
				{assign var="atsNo" value=$atsNo+1}
				{if $atsNo > $atsLimit}{break}{/if}
				<li class="ats-articles__item"><span class="ats-articles__no">{$section.title|escape}</span>{include file="frontend/objects/article_summary.tpl" heading=$gcArticleHeading}</li>
			{/foreach}
		{/foreach}
	</ul>
{else}
	{foreach from=$publishedSubmissions item=section}
		{if $section.articles}
			{if $section.title}<h2 class="ats-section">{$section.title|escape}</h2>{/if}
			<ul class="cmp_article_list articles ats-articles">
				{foreach from=$section.articles item=article}
					<li class="ats-articles__item">{include file="frontend/objects/article_summary.tpl" heading=$gcArticleHeading}</li>
				{/foreach}
			</ul>
		{/if}
	{/foreach}
{/if}
