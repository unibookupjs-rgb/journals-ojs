{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/gcSectionNav.tpl
 *
 * Section menu of the inner pages and link columns of the footer: items of the primary menu split
 * into "Journal" and "For authors" ($sicAuthorPages from the theme plugin). $id = sicSide | sicFooter.
 *}
{if $navigationMenu && $gcUrlBase}
	{foreach from=['journal','authors'] item=sicGroup}
		<{if $id == 'sicFooter'}div{else}nav aria-label="{translate|escape key="plugins.themes.gcass.footer.`$sicGroup`"}"{/if} class="{if $id == 'sicFooter'}sic-foot__col{else}sic-side__group{/if}">
			<h2 class="sic-side__title">{translate key="plugins.themes.gcass.footer.`$sicGroup`"}</h2>
			<ul>
				{foreach from=$navigationMenu->menuTree item=gcAssignment}
					{if !$gcAssignment->navigationMenuItem->getIsDisplayed()}{continue}{/if}
					{assign var="gcItemUrl" value=$gcAssignment->navigationMenuItem->getUrl()}
					{if !$gcItemUrl || $gcItemUrl|strpos:$gcUrlBase !== 0}{continue}{/if}
					{assign var="gcKey" value=$gcItemUrl|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
					{if in_array($gcKey, $sicAuthorPages)}{assign var="sicItemGroup" value="authors"}{else}{assign var="sicItemGroup" value="journal"}{/if}
					{if $sicItemGroup != $sicGroup}{continue}{/if}
					<li{if $gcKey == $gcNavKey} class="is-active"{/if}><a href="{$gcItemUrl}"{if $gcKey == $gcNavKey} aria-current="page"{/if}>{$gcAssignment->navigationMenuItem->getLocalizedTitle()}</a></li>
				{/foreach}
				{if $id == 'sicFooter' && $sicGroup == 'journal'}
					<li><a href="{url page="about" op="privacy"}">{translate key="plugins.themes.gcass.footer.privacy"}</a></li>
					<li><a href="https://journals.upjs.sk/">{translate key="plugins.themes.gcass.footer.portal"}</a></li>
				{/if}
			</ul>
		</{if $id == 'sicFooter'}div{else}nav{/if}>
	{/foreach}
{/if}
