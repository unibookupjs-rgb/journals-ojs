{**
 * plugins/themes/thaisziaTheme/templates/frontend/objects/gcIssueArticles.tpl
 *
 * 1.1.0: articles of an issue grouped by section, numbered list (01, 02 …).
 * Section headings are shown only when the issue has more than one section (home page)
 * or always on the issue page.
 * @uses $publishedSubmissions, $gcIsHome, $gcSectionHeading, $gcArticleHeading
 *}
<div class="sections gc-articles">
	{foreach name=sections from=$publishedSubmissions item=section}
		{if $section.articles}
			<div class="section">
				{if $section.title && (!$gcIsHome || count($publishedSubmissions) > 1)}
					<{$gcSectionHeading} class="gc-articles__section">{$section.title|escape}</{$gcSectionHeading}>
				{/if}
				<ol class="cmp_article_list articles gc-articles__list">
					{foreach from=$section.articles item=article}
						<li class="gc-articles__item">
							{include file="frontend/objects/article_summary.tpl" heading=$gcArticleHeading}
						</li>
					{/foreach}
				</ol>
			</div>
		{/if}
	{/foreach}
</div>
