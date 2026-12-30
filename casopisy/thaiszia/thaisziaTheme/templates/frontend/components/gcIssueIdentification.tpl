{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/gcIssueIdentification.tpl
 *
 * "Ročník 20 · Číslo 1 · 2026" – built from the issue's own data and its
 * "show volume / number / year" settings. No title (shown separately).
 *
 * @uses $issue Issue
 * @uses $gcShort bool  Short form for covers: "20 / 1 / 2026"
 * @uses $gcNoYear bool Omit the year (archive cards are grouped by year)
 *}
{strip}
{assign var="gcParts" value=[]}
{if $gcShort}
	{if $issue->getVolume()}{append var="gcParts" value=$issue->getVolume()}{/if}
	{if $issue->getNumber()}{append var="gcParts" value=$issue->getNumber()}{/if}
	{if $issue->getYear()}{append var="gcParts" value=$issue->getYear()}{/if}
	{foreach from=$gcParts item="gcPart" name="gcIdParts"}{if !$smarty.foreach.gcIdParts.first} / {/if}{$gcPart|escape}{/foreach}
{else}
	{if $issue->getShowVolume() && $issue->getVolume()}{capture append="gcParts"}{translate key="plugins.themes.gcass.volume"} {$issue->getVolume()|escape}{/capture}{/if}
	{if $issue->getShowNumber() && $issue->getNumber()}{capture append="gcParts"}{translate key="plugins.themes.gcass.number"} {$issue->getNumber()|escape}{/capture}{/if}
	{if !$gcNoYear && $issue->getShowYear() && $issue->getYear()}{capture append="gcParts"}{$issue->getYear()|escape}{/capture}{/if}
	{foreach from=$gcParts item="gcPart" name="gcIdParts"}{if !$smarty.foreach.gcIdParts.first}<span class="gc-sep" aria-hidden="true"> · </span><span class="pkp_screen_reader">, </span>{/if}{$gcPart}{/foreach}
{/if}
{/strip}
