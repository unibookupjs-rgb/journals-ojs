{** Name of an issue – its title (if shown) or "číslo 3–4". @uses $issue Issue *}{strip}
{if $issue->getShowTitle() && $issue->getLocalizedTitle()}{$issue->getLocalizedTitle()|escape}{else}{translate key="plugins.themes.gcass.number"} {$issue->getNumber()|replace:"-":"–"|escape}{/if}
{/strip}