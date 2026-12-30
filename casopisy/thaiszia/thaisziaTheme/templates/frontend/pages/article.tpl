{**
 * Thaiszia 1.1.0: taken over from the GC theme.
 * plugins/themes/thaisziaTheme/templates/frontend/pages/article.tpl
 *
 * Article landing page (overrides templates/frontend/pages/article.tpl).
 * Only change: the page-footer hook output (e.g. "Recommend Similar Articles")
 * is captured first, so the article side menu links to it only if it exists.
 * The hook output itself is printed at the same place as in the Default theme.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$article->getCurrentPublication()->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}

{capture assign="thzArticlePageFooter"}{call_hook name="Templates::Article::Footer::PageFooter"}{/capture}

<div class="page page_article">
	{include file="frontend/components/breadcrumbs_article.tpl"}

	{* Show article overview *}
	{include file="frontend/objects/article_details.tpl"}

	{$thzArticlePageFooter}
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
