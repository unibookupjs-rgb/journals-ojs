{**
 * plugins/themes/sicJournalTheme/templates/frontend/objects/issue_toc.tpl
 *
 * Issue table of contents (overrides templates/frontend/objects/issue_toc.tpl): cover, issue data and
 * full issue files on top, numbered articles below.
 *
 * @uses $issue Issue
 * @uses $issueGalleys array
 * @uses $publishedSubmissions array Sections with their articles
 *}
<div class="obj_issue_toc sic-issue">
	{if !$issue->getPublished()}
		{include file="frontend/components/notification.tpl" type="warning" messageKey="editor.issues.preview"}
	{/if}
	<div class="sic-issue__top">
		<div class="sic-issue__cover">{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=null}</div>
		<div>
			<p><strong>{include file="frontend/components/gcIssueIdentification.tpl"}</strong></p>
			{if $currentJournal->getData('onlineIssn')}<p>ISSN: {$currentJournal->getData('onlineIssn')|escape}</p>{/if}
			{if $issue->getDatePublished()}<p>{translate key="plugins.themes.sicJournal.dateOfPublication"}: {$issue->getDatePublished()|date_format:$dateFormatShort}</p>{/if}
			{assign var=doiObject value=$issue->getData('doiObject')}
			{if $doiObject}<p>DOI: <a href="{$doiObject->getData('resolvingUrl')|escape}">{$doiObject->getData('resolvingUrl')|escape}</a></p>{/if}
			{if $issueGalleys}
				<ul class="galleys_links sic-issue__files" aria-label="{translate|escape key="issue.fullIssue"}">
					{foreach from=$issueGalleys item=galley}
						<li>{include file="frontend/objects/galley_link.tpl" parent=$issue purchaseFee=$currentJournal->getData('purchaseIssueFee') purchaseCurrency=$currentJournal->getData('currency') gcLabel=$galley->getGalleyLabel() gcClass="sic-btn"}</li>
					{/foreach}
				</ul>
			{/if}
			{if $issue->hasDescription()}<div class="description sic-issue__description">{$issue->getLocalizedDescription()|strip_unsafe_html}</div>{/if}
		</div>
	</div>
	{include file="frontend/objects/gcIssueArticles.tpl" sicLimit=0 gcArticleHeading="h3"}
</div>
