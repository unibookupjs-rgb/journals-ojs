{**
 * plugins/themes/thaisziaTheme/templates/frontend/objects/issue_toc.tpl
 *
 * Issue table of contents (overrides templates/frontend/objects/issue_toc.tpl).
 * Used on the journal home page (current issue, $gcIsHome=true) and on issue pages.
 *
 * @uses $issue Issue
 * @uses $issueGalleys array
 * @uses $publishedSubmissions array Sections with their articles
 * @uses $gcIsHome bool Home page variant (eyebrow, issue title, "View issue" button)
 * @uses $heading string Heading level for section titles (h2 by default)
  * 1.1.0: two layouts – home page (cover left, numbered articles right, buttons) and issue page
 * (numbered contents left, cover + issue details right).
 *}
{if !$heading}
	{assign var="heading" value="h2"}
{/if}
{capture assign="gcIssueUrl"}{url page="issue" op="view" path=$issue->getBestIssueId()}{/capture}
{if $issue->getShowTitle()}
	{assign var="gcIssueTitle" value=$issue->getLocalizedTitle()}
{else}
	{assign var="gcIssueTitle" value=""}
{/if}
{assign var="gcRoman" value=$gcVolumeRoman|default:$issue->getVolume()}

<div class="obj_issue_toc gc-issue{if $gcIsHome} gc-issue--home{else} gc-issue--page{/if}">

	{if !$issue->getPublished()}
		{include file="frontend/components/notification.tpl" type="warning" messageKey="editor.issues.preview"}
	{/if}

	{if $gcIsHome}
		{* ---------- home page ---------- *}
		<div class="gc-issue__cover cover">
			{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=$gcIssueUrl}
		</div>
		<div class="gc-issue__main">
			<div class="gc-issue__head">
				<div>
					<p class="gc-kicker">
						{if $issue->getVolume()}{translate key="plugins.themes.gcass.volume"} {$gcRoman|escape} · {/if}{if $issue->getNumber()}{translate key="plugins.themes.gcass.number"} {$issue->getNumber()|escape}{/if}{if $issue->getDatePublished()} · {$issue->getDatePublished()|date_format:$dateFormatLong}{/if}
					</p>
					<h2 class="gc-h2 gc-issue__title">{translate key="plugins.themes.gcass.currentIssue"}</h2>
				</div>
				<a class="gc-link-line gc-issue__all" href="{$gcIssueUrl}">{translate key="plugins.themes.gcass.issue.whole"} <span aria-hidden="true">→</span></a>
			</div>
			{include file="frontend/objects/gcIssueArticles.tpl" gcSectionHeading="h3" gcArticleHeading="h3"}
			<p class="gc-buttons gc-issue__buttons">
				<a class="gc-btn gc-btn--outline" href="{url page="issue" op="archive"}">{translate key="plugins.themes.gcass.issue.archiveButton"}</a>
				<a class="gc-btn gc-btn--primary" href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.submit"}</a>
			</p>
		</div>
	{else}
		{* ---------- issue page ---------- *}
		<div class="gc-issue__main">
			{if $issue->getDatePublished()}
				<p class="gc-kicker">{translate key="plugins.themes.gcass.issue.issuedOn" date=$issue->getDatePublished()|date_format:$dateFormatLong}</p>
			{/if}
			<h2 class="gc-h2">{translate key="plugins.themes.gcass.issue.contents"}</h2>

			{if $issueGalleys}
				{capture assign="gcWholePdf"}{translate key="plugins.themes.gcass.issue.wholePdf"}{/capture}
				<ul class="galleys_links gc-issue__galleys" aria-label="{translate|escape key="issue.fullIssue"}">
					{foreach from=$issueGalleys item=galley}
						<li>
							{include file="frontend/objects/galley_link.tpl" parent=$issue purchaseFee=$currentJournal->getData('purchaseIssueFee') purchaseCurrency=$currentJournal->getData('currency') gcLabel=$gcWholePdf gcClass="gc-btn gc-btn--primary"}
						</li>
					{/foreach}
				</ul>
			{/if}

			{if $issue->hasDescription()}
				<div class="description gc-issue__description">
					{$issue->getLocalizedDescription()|strip_unsafe_html}
				</div>
			{/if}

			{include file="frontend/objects/gcIssueArticles.tpl" gcSectionHeading=$heading gcArticleHeading="h3"}
		</div>

		<aside class="gc-issue__aside">
			<div class="gc-issue__cover cover">
				{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=null}
			</div>
			<div class="gc-box">
				<h2 class="gc-box__title">{translate key="plugins.themes.gcass.issue.facts"}</h2>
				<dl class="gc-box__list">
					{if $issue->getVolume()}<div><dt>{translate key="plugins.themes.gcass.volume"}</dt><dd>{$gcRoman|escape}{if $issue->getYear()} ({$issue->getYear()|escape}){/if}</dd></div>{/if}
					{if $issue->getNumber()}<div><dt>{translate key="plugins.themes.gcass.number"}</dt><dd>{$issue->getNumber()|escape}</dd></div>{/if}
					{if $issue->getDatePublished()}<div><dt>{translate key="plugins.themes.gcass.published"}</dt><dd>{$issue->getDatePublished()|date_format:$dateFormatShort}</dd></div>{/if}
					{if $currentJournal->getData('onlineIssn')}<div><dt>{translate key="plugins.themes.gcass.issue.onlineIssn"}</dt><dd>{$currentJournal->getData('onlineIssn')|escape}</dd></div>{/if}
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
			</div>
		</aside>
	{/if}
</div>
