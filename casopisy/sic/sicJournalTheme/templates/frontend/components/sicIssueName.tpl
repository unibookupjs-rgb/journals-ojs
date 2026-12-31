{** SIC: name of an issue – its title (special issue) or "Číslo 2". @uses $issue Issue *}{strip}
{if $issue->getShowTitle() && $issue->getLocalizedTitle()}{$issue->getLocalizedTitle()|escape}{else}{translate key="plugins.themes.gcass.number"} {$issue->getNumber()|escape}{/if}
{/strip}