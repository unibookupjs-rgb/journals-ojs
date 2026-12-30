{**
 * plugins/themes/thaisziaTheme/templates/frontend/objects/issue_toc.tpl
 *
 * Thaiszia 1.1.0: issue table of contents (overrides templates/frontend/objects/issue_toc.tpl).
 * Layout as in the GC theme: numbered contents on the left (same list as on the home page),
 * cover and issue details on the right. The home page has its own markup in indexJournal.tpl.
 *
 * @uses $issue Issue
 * @uses $issueGalleys array
 * @uses $publishedSubmissions array Sections with their articles
 * @uses $heading string Heading level for section titles (h2 by default)
 *}
{if !$heading}
	{assign var="heading" value="h2"}
{/if}

<div class="obj_issue_toc thz-issue-toc">

	{if !$issue->getPublished()}
		{include file="frontend/components/notification.tpl" type="warning" messageKey="editor.issues.preview"}
	{/if}

	<div class="thz-issue-toc__main">
		<div class="thz-sec-head">
			<h2>{translate key="plugins.themes.thaiszia.issue.contents"}</h2>
			{if $issue->getDatePublished()}
				<p>{translate key="submissions.published"}: <strong>{$issue->getDatePublished()|date_format:$dateFormatLong}</strong></p>
			{/if}
		</div>

		{if $issueGalleys}
			<ul class="galleys_links thz-issue-toc__galleys" aria-label="{translate|escape key="issue.fullIssue"}">
				{capture assign="thzWholePdf"}{translate key="plugins.themes.thaiszia.issue.wholePdf"}{/capture}
				{foreach from=$issueGalleys item=galley}
					<li>
						{include file="frontend/objects/galley_link.tpl" parent=$issue purchaseFee=$currentJournal->getData('purchaseIssueFee') purchaseCurrency=$currentJournal->getData('currency') thzLabel=$thzWholePdf thzClass="thz-btn thz-btn--dark"}
					</li>
				{/foreach}
			</ul>
		{/if}

		{if $issue->hasDescription()}
			<div class="description thz-issue-toc__description">
				{$issue->getLocalizedDescription()|strip_unsafe_html}
			</div>
		{/if}

		<div class="sections thz-toc">
			{foreach name=sections from=$publishedSubmissions item=section}
				{if $section.articles}
					<div class="section">
						{if $section.title}
							<{$heading} class="thz-toc__section">{$section.title|escape}</{$heading}>
						{/if}
						<ol class="cmp_article_list articles thz-toc__list">
							{foreach from=$section.articles item=article}
								<li>
									{include file="frontend/objects/article_summary.tpl" heading="h3"}
								</li>
							{/foreach}
						</ol>
					</div>
				{/if}
			{/foreach}
		</div>
	</div>

	<aside class="thz-issue-toc__aside">
		<div class="thz-issue__cover">
			{assign var=thzCover value=$issue->getLocalizedCoverImageUrl()}
			{if $thzCover}
				<img src="{$thzCover|escape}" alt="{$issue->getLocalizedCoverImageAltText()|default:''|escape}">
			{else}
				<span class="thz-cover">
					<span class="thz-cover__top"><span class="thz-cover__t">THAISZIA</span><span class="thz-cover__s">Journal of Botany</span></span>
					<svg viewBox="0 0 150 180" fill="none" stroke="currentColor" stroke-width="1.2" aria-hidden="true" focusable="false"><path d="M75 175 C72 120 78 70 75 10"/><path d="M75 140 C55 132 40 118 28 100 M75 140 C95 132 110 118 122 100 M75 100 C58 93 46 82 36 66 M75 100 C92 93 104 82 114 66 M75 62 C64 56 56 47 50 36 M75 62 C86 56 94 47 100 36"/></svg>
					<span class="thz-cover__v">{$issue->getIssueIdentification()|escape}</span>
				</span>
			{/if}
		</div>
		<div class="thz-box">
			<h2 class="thz-box__title">{translate key="plugins.themes.thaiszia.issue.facts"}</h2>
			<dl class="thz-box__list">
				{if $issue->getVolume()}<div><dt>{translate key="plugins.themes.thaiszia.volume"}</dt><dd>{$issue->getVolume()|escape}{if $issue->getYear()} ({$issue->getYear()|escape}){/if}</dd></div>{/if}
				{if $issue->getNumber()}<div><dt>{translate key="plugins.themes.thaiszia.number"}</dt><dd>{$issue->getNumber()|escape}</dd></div>{/if}
				{if $issue->getDatePublished()}<div><dt>{translate key="plugins.themes.thaiszia.published"}</dt><dd>{$issue->getDatePublished()|date_format:$dateFormatShort}</dd></div>{/if}
				{if $currentJournal->getData('printIssn')}<div><dt>ISSN</dt><dd>{$currentJournal->getData('printIssn')|escape}</dd></div>{/if}
				{if $currentJournal->getData('onlineIssn')}<div><dt>{translate key="plugins.themes.thaiszia.issue.onlineIssn"}</dt><dd>{$currentJournal->getData('onlineIssn')|escape}</dd></div>{/if}
				{assign var=doiObject value=$issue->getData('doiObject')}
				{if $doiObject}
					{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
					<div><dt>DOI</dt><dd><a href="{$doiUrl}">{$doiUrl}</a></dd></div>
				{/if}
				{foreach from=$pubIdPlugins item=pubIdPlugin}
					{assign var=pubId value=$issue->getStoredPubId($pubIdPlugin->getPubIdType())}
					{if $pubId}
						{assign var="resolvingUrl" value=$pubIdPlugin->getResolvingURL($currentJournal->getId(), $pubId)|escape}
						<div><dt>{$pubIdPlugin->getPubIdDisplayType()|escape}</dt><dd>{if $resolvingUrl}<a href="{$resolvingUrl}">{$resolvingUrl}</a>{else}{$pubId|escape}{/if}</dd></div>
					{/if}
				{/foreach}
			</dl>
			<p class="thz-box__more"><a href="{url page="issue" op="archive"}">{translate key="journal.viewAllIssues"} →</a></p>
		</div>
	</aside>
</div>
