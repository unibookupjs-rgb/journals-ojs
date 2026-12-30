{**
 * plugins/themes/thaisziaTheme/templates/frontend/pages/issue.tpl
 *
 * Thaiszia 1.1.0: issue page without the OJS sidebar (layout as in the GC theme).
 * Copy of the OJS 3.5 issue page; the table of contents is in frontend/objects/issue_toc.tpl.
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @uses $issue Issue The issue
 * @uses $issueIdentification string Label for this issue
 * @uses $issueGalleys array Galleys for the entire issue
 * @uses $primaryGenreIds array List of file genre IDs for primary types
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$issueIdentification}

<div class="page page_issue thz-issue-page">

	{* Display a message if no current issue exists *}
	{if !$issue}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitleKey="current.noCurrentIssue"}
		<h1>
			{translate key="current.noCurrentIssue"}
		</h1>
		{include file="frontend/components/notification.tpl" type="warning" messageKey="current.noCurrentIssueDesc"}

	{* Display an issue with the Table of Contents *}
	{else}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitle=$issueIdentification}
		<p class="thz-kicker">{translate key="issue.issue"}</p>
		<h1 class="thz-page-title">{$issueIdentification|escape}</h1>
		{include file="frontend/objects/issue_toc.tpl"}
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
