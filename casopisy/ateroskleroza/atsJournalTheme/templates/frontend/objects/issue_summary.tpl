{**
 * plugins/themes/atsJournalTheme/templates/frontend/objects/issue_summary.tpl
 *
 * Archive card: uniform cover + "Ročník 20 · Číslo 1" caption (+ issue title if shown)
 * (overrides templates/frontend/objects/issue_summary.tpl).
 *
 * @uses $issue Issue
 * @uses $gcCompact bool optional – compact archive card (small cover, month of publication, contents link)
 * @uses $gcIssueMonth string optional – "december 2025"
 *}
{capture assign="gcIssueUrl"}{url page="issue" op="view" path=$issue->getBestIssueId()}{/capture}
{if $issue->getShowTitle()}
	{assign var="gcIssueTitle" value=$issue->getLocalizedTitle()}
{else}
	{assign var="gcIssueTitle" value=""}
{/if}
{capture assign="gcIssueSeries"}{include file="frontend/components/gcIssueIdentification.tpl" gcShort=false gcNoYear=true}{/capture}
<div class="obj_issue_summary gc-issue-card{if $gcCompact} gc-issue-card--compact{/if}">
	{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=$gcIssueUrl}
	{if $gcCompact}<div class="gc-issue-card__body">{/if}
	<h3 class="gc-issue-card__title">
		<a class="title" href="{$gcIssueUrl}">
			{if $gcIssueSeries|strip:""}{$gcIssueSeries}{else}{$gcIssueTitle|escape}{/if}
		</a>
	</h3>
	{if $gcIssueTitle && $gcIssueSeries|strip:""}
		<p class="gc-issue-card__subtitle">{$gcIssueTitle|escape}</p>
	{/if}
	{if $gcCompact}
		{if $gcIssueMonth}<p class="gc-issue-card__date">{$gcIssueMonth|escape}</p>{/if}
		<a class="gc-issue-card__link" href="{$gcIssueUrl}">{translate key="plugins.themes.gcass.archiveIssueContents"}<span class="pkp_screen_reader">: {if $gcIssueSeries|strip:""}{$gcIssueSeries|strip_tags}{else}{$gcIssueTitle|escape}{/if}</span> <span aria-hidden="true">→</span></a>
	</div>
	{/if}
</div>
