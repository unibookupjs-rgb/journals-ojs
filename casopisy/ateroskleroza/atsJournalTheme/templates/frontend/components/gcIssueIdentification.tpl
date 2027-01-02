{**
 * plugins/themes/atsJournalTheme/templates/frontend/components/gcIssueIdentification.tpl
 *
 * Issue label: "Ročník 30 (2026), číslo 3–4".
 * @uses $issue Issue
 *}{strip}
{if $issue->getVolume()}{translate key="plugins.themes.gcass.volume"} {$issue->getVolume()|escape}{if $issue->getYear()} ({$issue->getYear()|escape}){/if}, {/if}
{include file="frontend/components/atsIssueName.tpl"}
{/strip}