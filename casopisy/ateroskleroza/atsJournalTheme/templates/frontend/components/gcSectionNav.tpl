{**
 * plugins/themes/atsJournalTheme/templates/frontend/components/gcSectionNav.tpl
 *
 * Section menu of the inner pages and link columns of the footer: items of the primary menu split
 * into "Journal" and "For authors" ($atsAuthorPages from the theme plugin). $id = atsSide | atsFooter.
 *}
{if $navigationMenu && $gcUrlBase}
	{foreach from=['journal','authors'] item=atsGroup}
		<{if $id == 'atsFooter'}div{else}nav aria-label="{translate|escape key="plugins.themes.gcass.footer.`$atsGroup`"}"{/if} class="{if $id == 'atsFooter'}ats-foot__col{else}ats-side__group{/if}">
			<h2 class="ats-side__title">{translate key="plugins.themes.gcass.footer.`$atsGroup`"}</h2>
			<ul>
				{foreach from=$navigationMenu->menuTree item=gcAssignment}
					{if !$gcAssignment->navigationMenuItem->getIsDisplayed()}{continue}{/if}
					{assign var="gcItemUrl" value=$gcAssignment->navigationMenuItem->getUrl()}
					{if !$gcItemUrl || $gcItemUrl|strpos:$gcUrlBase !== 0}{continue}{/if}
					{assign var="gcKey" value=$gcItemUrl|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
					{if in_array($gcKey, $atsAuthorPages)}{assign var="atsItemGroup" value="authors"}{else}{assign var="atsItemGroup" value="journal"}{/if}
					{if $atsItemGroup != $atsGroup}{continue}{/if}
					<li{if $gcKey == $gcNavKey} class="is-active"{/if}><a href="{$gcItemUrl}"{if $gcKey == $gcNavKey} aria-current="page"{/if}>{$gcAssignment->navigationMenuItem->getLocalizedTitle()}</a></li>
				{/foreach}
				{if $id == 'atsFooter' && $atsGroup == 'journal'}
					<li><a href="{url page="about" op="privacy"}">{translate key="plugins.themes.gcass.footer.privacy"}</a></li>
					<li><a href="https://journals.upjs.sk/">{translate key="plugins.themes.gcass.footer.portal"}</a></li>
				{/if}
			</ul>
		</{if $id == 'atsFooter'}div{else}nav{/if}>
	{/foreach}
{/if}
