{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/gcIssueCover.tpl
 *
 * Issue cover with uniform proportions. If the issue has no cover image, a
 * neutral typographic placeholder is generated from the journal name and the
 * issue's own volume / number / year (no invented content).
 *
 * @uses $issue Issue
 * @uses $gcCoverLink string|null optional URL
 *}
{assign var="gcCoverUrl" value=$issue->getLocalizedCoverImageUrl()}
{if $gcCoverLink}<a class="gc-cover" href="{$gcCoverLink|escape}" tabindex="-1" aria-hidden="true">{else}<div class="gc-cover">{/if}
	{if $gcCoverUrl}
		{capture assign="gcDefaultAlt"}{translate key="issue.viewIssueIdentification" identification=$issue->getIssueIdentification()|escape}{/capture}
		<img src="{$gcCoverUrl|escape}" alt="{if $gcCoverLink}{else}{$issue->getLocalizedCoverImageAltText()|escape|default:$gcDefaultAlt}{/if}" loading="lazy">
	{else}
		<span class="gc-cover__placeholder">
			<span class="gc-cover__name">{$currentJournal->getLocalizedName()|escape}</span>
			<span class="gc-cover__id">{include file="frontend/components/gcIssueIdentification.tpl" gcShort=true}</span>
		</span>
	{/if}
{if $gcCoverLink}</a>{else}</div>{/if}
