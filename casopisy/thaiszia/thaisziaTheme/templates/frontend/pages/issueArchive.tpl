{**
 * plugins/themes/thaisziaTheme/templates/frontend/pages/issueArchive.tpl
 *
 * Issue archive (overrides templates/frontend/pages/issueArchive.tpl).
 * 1.1.0 layout: "Najnovšie čísla" – the newest issues as covers (current issue marked),
 * "Staršie ročníky" – remaining years as rows: year · volume · links to issue 1, 2 …
 * All published issues on one page (data from GcassThemePlugin::getArchiveOverview).
 * Falls back to the native paginated $issues if the theme data is missing.
 *}
{capture assign="pageTitle"}{translate key="plugins.themes.gcass.archiveTitle"}{/capture}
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
		<section class="gc-archive__latest">
			{if $gcArchiveStats && $gcArchiveStats.issues}
				<p class="gc-kicker">{$gcArchiveStats.from|escape} – {$gcArchiveStats.to|escape} · {translate key="plugins.themes.gcass.archive.stats" volumes=$gcArchiveStats.volumes issues=$gcArchiveStats.issues}</p>
			{/if}
			<h2 class="gc-h2">{translate key="plugins.themes.gcass.archive.latest"}</h2>
			<ul class="gc-archive__grid">
				{foreach from=$gcLatest item=issue}
					{capture assign="gcUrl"}{url op="view" path=$issue->getBestIssueId()}{/capture}
					<li class="gc-archive__card">
						<a class="gc-archive__cover" href="{$gcUrl}" aria-hidden="true" tabindex="-1">
							{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=null}
						</a>
						<h3 class="gc-archive__card-title"><a href="{$gcUrl}">{$issue->getYear()|escape}{if $issue->getNumber()} / {$issue->getNumber()|escape}{/if}</a></h3>
						{if $issue->getVolume()}
							<p class="gc-archive__card-vol">{translate key="plugins.themes.gcass.volume"} {$gcIssueRoman[$issue->getId()]|default:$issue->getVolume()|escape}</p>
						{/if}
						{if $issue->getId() == $gcCurrentIssueId}
							<span class="gc-badge">{translate key="plugins.themes.gcass.archive.current"}</span>
						{/if}
					</li>
				{/foreach}
			</ul>
		</section>

		{if $gcArchiveOlder}
			<section class="gc-archive__older">
				<h2 class="gc-h2">{translate key="plugins.themes.gcass.archive.older"}</h2>
				<ul class="gc-archive__years">
					{foreach from=$gcArchiveOlder key=gcYear item=gcRow}
						<li class="gc-archive__year">
							<span class="gc-archive__year-no">{$gcYear|escape}</span>
							<span class="gc-archive__year-vol">{if $gcRow.roman}{translate key="plugins.themes.gcass.volume"} {$gcRow.roman|escape}{/if}</span>
							<span class="gc-archive__year-issues">
								{foreach from=$gcRow.issues item=issue}
									<a href="{url op="view" path=$issue->getBestIssueId()}">{translate key="plugins.themes.gcass.number"} {$issue->getNumber()|default:$issue->getIssueIdentification()|escape}</a>
								{/foreach}
							</span>
						</li>
					{/foreach}
				</ul>
			</section>
		{/if}

		{if !$gcArchiveLatest && ($prevPage || $nextPage)}
			{capture assign="prevUrl"}{if $prevPage > 1}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$prevPage}{elseif $prevPage === 1}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}{/if}{/capture}
			{capture assign="nextUrl"}{if $nextPage}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$nextPage}{/if}{/capture}
			{include file="frontend/components/pagination.tpl" prevUrl=$prevUrl nextUrl=$nextUrl showingStart=$showingStart showingEnd=$showingEnd total=$total}
		{/if}
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
