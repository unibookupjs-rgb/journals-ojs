{**
 * plugins/themes/sicJournalTheme/templates/frontend/pages/issueArchive.tpl
 *
 * Issue archive (overrides templates/frontend/pages/issueArchive.tpl).
 * The two newest issues as covers, then all years as rows: year · volume · links to the issues.
 * All published issues on one page (data from GcassThemePlugin::getArchiveOverview).
 * Falls back to the native paginated $issues if the theme data is missing.
 *}
{capture assign="pageTitle"}{translate key="plugins.themes.gcass.archive"}{/capture}
{include file="frontend/components/header.tpl" pageTitleTranslated=$pageTitle}

{if $gcArchiveLatest}
	{assign var="gcLatest" value=$gcArchiveLatest}
{else}
	{assign var="gcLatest" value=$issues}
{/if}

<div class="page page_issue_archive gc-archive">
	{capture assign="gcCrumb"}{translate key="plugins.themes.gcass.archive"}{/capture}
	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$gcCrumb}
	<h1>{$pageTitle|escape}</h1>

	{if !$gcLatest}
		<p class="gc-archive__empty">{translate key="current.noCurrentIssueDesc"}</p>
	{else}
		<ul class="sic-latest">
			{foreach from=$gcLatest item=issue}
				{capture assign="gcUrl"}{url op="view" path=$issue->getBestIssueId()}{/capture}
				<li>
					<a class="sic-latest__cover" href="{$gcUrl}" aria-hidden="true" tabindex="-1">{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=null}</a>
					<div>
						<h2><a href="{$gcUrl}">{include file="frontend/components/sicIssueName.tpl"}</a></h2>
						<p>{translate key="plugins.themes.gcass.volume"} {$issue->getVolume()|escape}.{$issue->getYear()|escape}{if $issue->getDatePublished()}<br>{$issue->getDatePublished()|date_format:$dateFormatShort}{/if}</p>
						<a class="sic-btn sic-btn--fill" href="{$gcUrl}">{translate key="plugins.themes.gcass.viewIssue"}</a>
					</div>
				</li>
			{/foreach}
		</ul>
		{if $gcArchiveOlder}
			<ul class="sic-years">
				{foreach from=$gcArchiveOlder key=gcYear item=gcRow}
					<li>
						<span class="sic-years__no">{$gcYear|escape}</span>
						<span class="sic-years__vol">{foreach from=$gcRow.issues item=issue name=v}{if $smarty.foreach.v.first && $issue->getVolume()}{translate key="plugins.themes.gcass.volume"} {$issue->getVolume()|escape}{/if}{/foreach}</span>
						<span class="sic-years__issues">{foreach from=$gcRow.issues item=issue}<a class="sic-btn" href="{url op="view" path=$issue->getBestIssueId()}">{include file="frontend/components/sicIssueName.tpl"}</a>{/foreach}</span>
					</li>
				{/foreach}
			</ul>
		{/if}

		{if !$gcArchiveLatest && ($prevPage || $nextPage)}
			{capture assign="prevUrl"}{if $prevPage > 1}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$prevPage}{elseif $prevPage === 1}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}{/if}{/capture}
			{capture assign="nextUrl"}{if $nextPage}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$nextPage}{/if}{/capture}
			{include file="frontend/components/pagination.tpl" prevUrl=$prevUrl nextUrl=$nextUrl showingStart=$showingStart showingEnd=$showingEnd total=$total}
		{/if}
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
