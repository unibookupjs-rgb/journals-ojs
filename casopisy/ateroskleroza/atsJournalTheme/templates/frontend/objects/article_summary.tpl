{**
 * plugins/themes/atsJournalTheme/templates/frontend/objects/article_summary.tpl
 *
 * Article in a list (issue table of contents, home page, search results).
 * Overrides templates/frontend/objects/article_summary.tpl (OJS 3.5.0-5).
 *
 * Bilingual layout (as on the former journal website):
 *   KÁČEROVÁ Marcela, ONDOŠ Slavomír          ← authors: FAMILY NAME Given name, each a link to all their articles
 *   Title in the language of the page          ← bold, link to the article (SK page: Slovak title, EN page: English)
 *   Title in the other language(s)             ← italic
 *   PDF                                        ← galley button(s) on the right, native OJS label
 * Data, access rules, "show/hide authors in TOC", galley filtering and the hook are those of the core template.
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @hook Templates::Issue::Issue::Article []
 *}
{assign var=publication value=$article->getCurrentPublication()}

{assign var=articlePath value=$publication->getData('urlPath')|default:$article->getId()}
{if !$heading}
	{assign var="heading" value="h2"}
{/if}

{if (!$section.hideAuthor && $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_DEFAULT) || $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_SHOW}
	{assign var="showAuthor" value=true}
{/if}

{if $journal}
	{capture assign="gcArticleUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE journal=$journal->getPath() page="article" op="view" path=$articlePath}{/capture}
{else}
	{capture assign="gcArticleUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="article" op="view" path=$articlePath}{/capture}
{/if}

{* Title in the language of the page first (if the article has it), otherwise in the language
   of the article; then the titles in the other languages *}
{assign var="gcTitles" value=$publication->getData('title')}
{if $gcTitles && $gcTitles[$currentLocale]}
	{assign var="gcPubLocale" value=$currentLocale}
{else}
	{assign var="gcPubLocale" value=$publication->getData('locale')}
	{if !$gcPubLocale || !$gcTitles || !$gcTitles[$gcPubLocale]}
		{assign var="gcPubLocale" value=null}
	{/if}
{/if}

<div class="obj_article_summary gc-summary">
	{if $publication->getLocalizedData('coverImage')}
		<div class="cover">
			<a href="{$gcArticleUrl}" class="file">
				{assign var="coverImage" value=$publication->getLocalizedData('coverImage')}
				<img
					src="{$publication->getLocalizedCoverImageUrl($article->getData('contextId'))|escape}"
					alt="{$coverImage.altText|escape|default:''}"
				>
			</a>
		</div>
	{/if}

	<{$heading} class="title">
		<a id="article-{$article->getId()}" href="{$gcArticleUrl}">
			{if $currentContext}
				{$publication->getLocalizedTitle($gcPubLocale, 'html')|strip_unsafe_html}
				{assign var=localizedSubtitle value=$publication->getLocalizedSubtitle($gcPubLocale, 'html')|strip_unsafe_html}
				{if $localizedSubtitle}
					<span class="subtitle">{$localizedSubtitle}</span>
				{/if}
			{else}
				{$publication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
				<span class="subtitle">
					{$journal->getLocalizedName()|escape}
				</span>
			{/if}
		</a>
	</{$heading}>

	{* Titles in the other languages (italic) *}
	{if $currentContext}
		{assign var="gcMainTitle" value=$publication->getLocalizedTitle($gcPubLocale, 'html')|strip_unsafe_html}
		{foreach from=$gcTitles key=gcTitleLocale item=gcTitleValue}
			{if $gcTitleValue && $gcTitleLocale != $gcPubLocale}
				{assign var="gcAltTitle" value=$publication->getLocalizedTitle($gcTitleLocale, 'html')|strip_unsafe_html}
				{if $gcAltTitle && $gcAltTitle != $gcMainTitle}
					<p class="gc-summary__alt-title" lang="{$gcTitleLocale|replace:"_":"-"|escape}">{$gcAltTitle}</p>
				{/if}
			{/if}
		{/foreach}
	{/if}

	{* Authors: FAMILY NAME Given name *}
	{if $showAuthor && $publication->getData('authors')}
		<p class="gc-summary__authors authors">
{strip}
			{foreach from=$publication->getData('authors') item=gcAuthor name=gcSummaryAuthors}
				{capture assign="gcAuthorTitle"}{translate key="plugins.themes.gcass.authorArticles" name=$gcAuthor->getFullName()|escape}{/capture}
				<a class="gc-author-link" href="{url page="search" op="search" authors=$gcAuthor->getFullName()}" title="{$gcAuthorTitle|escape}">
					{if $gcAuthor->getPreferredPublicName($currentLocale)}
						{$gcAuthor->getFullName()|escape}
					{else}
						{if $gcAuthor->getLocalizedFamilyName()}<span class="gc-summary__family">{$gcAuthor->getLocalizedFamilyName()|escape}</span>{if $gcAuthor->getLocalizedGivenName()}&#32;{/if}{/if}{$gcAuthor->getLocalizedGivenName()|escape}
					{/if}
				</a>{if !$smarty.foreach.gcSummaryAuthors.last},&#32;{/if}
			{/foreach}
			{/strip}
		</p>
	{/if}

	{assign var=submissionPages value=$publication->getData('pages')}
	{assign var=submissionDatePublished value=$publication->getData('datePublished')}
	{if $submissionPages || ($submissionDatePublished && $showDatePublished)}
	<div class="meta">
		{* Page numbers for this article *}
		{if $submissionPages}
			<div class="pages">{$submissionPages|escape}</div>
		{/if}

		{if $showDatePublished && $submissionDatePublished}
			<div class="published">
				{$submissionDatePublished|date_format:$dateFormatShort}
			</div>
		{/if}
	</div>
	{/if}

	{if !$hideGalleys}
		<ul class="galleys_links">
			{foreach from=$publication->getData('galleys') item=galley}
				{if $primaryGenreIds}
					{assign var="file" value=$galley->getFile()}
					{if !$galley->getData('urlRemote') && !($file && in_array($file->getGenreId(), $primaryGenreIds))}
						{continue}
					{/if}
				{/if}
				<li>
					{assign var="hasArticleAccess" value=$hasAccess}
					{if $currentContext->getSetting('publishingMode') == APP\journal\Journal::PUBLISHING_MODE_OPEN || $publication->getData('accessStatus') == APP\submission\Submission::ARTICLE_ACCESS_OPEN}
						{assign var="hasArticleAccess" value=1}
					{/if}
					{assign var="id" value="article-{$article->getId()}-galley-{$galley->getId()}"}
					{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication id=$id labelledBy="{$id} article-{$article->getId()}" hasAccess=$hasArticleAccess purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency')}
				</li>
			{/foreach}
		</ul>
	{/if}

	{call_hook name="Templates::Issue::Issue::Article"}
</div>
