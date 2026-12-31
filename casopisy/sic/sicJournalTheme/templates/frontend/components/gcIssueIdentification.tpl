{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/gcIssueIdentification.tpl
 *
 * SIC issue label as on the journal website: "Ročník 14.2026, Special issue" / "Ročník 14.2026, číslo 2".
 * @uses $issue Issue
 *}{strip}
{if $issue->getVolume()}{translate key="plugins.themes.gcass.volume"} {$issue->getVolume()|escape}{if $issue->getYear()}.{$issue->getYear()|escape}{/if}, {/if}
{include file="frontend/components/sicIssueName.tpl"}
{/strip}