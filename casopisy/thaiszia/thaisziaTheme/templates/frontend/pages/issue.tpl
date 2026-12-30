{**
 * plugins/themes/thaisziaTheme/templates/frontend/pages/issue.tpl
 * GC 1.1.0: copy of the OJS 3.5.0-5 issue page – short title in the page heading
 * ("Ročník XX · Číslo 1 (2026)", volume in Roman numerals); original: templates/frontend/pages/issue.tpl
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @brief Display a landing page for a single issue. It will show the table of contents
 *  (toc) or a cover image, with a click through to the toc.
 *
 * @uses $issue Issue The issue
 * @uses $issueIdentification string Label for this issue, consisting of one or
 *       more of the volume, number, year and title, depending on settings
 * @uses $issueGalleys array Galleys for the entire issue
 * @uses $primaryGenreIds array List of file genre IDs for primary types
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$issueIdentification}

<div class="page page_issue">

	{* Display a message if no current issue exists *}
	{if !$issue}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitleKey="current.noCurrentIssue"}
		<h1>
			{translate key="current.noCurrentIssue"}
		</h1>
		{include file="frontend/components/notification.tpl" type="warning" messageKey="current.noCurrentIssueDesc"}

	{* Display an issue with the Table of Contents *}
	{else}
		{capture assign="gcIssueHeading"}{strip}
			{if $issue->getVolume()}{translate key="plugins.themes.gcass.volume"} {$gcVolumeRoman|default:$issue->getVolume()|escape}{/if}
			{if $issue->getVolume() && $issue->getNumber()} · {/if}
			{if $issue->getNumber()}{translate key="plugins.themes.gcass.number"} {$issue->getNumber()|escape}{/if}
			{if !$issue->getVolume() && !$issue->getNumber()}{$issueIdentification|escape}{/if}
		{/strip}{/capture}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitle=$issueIdentification}
		<h1>{$gcIssueHeading}</h1>
		{include file="frontend/objects/issue_toc.tpl"}
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
