{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/gcSectionNav.tpl
 *
 * 1.2.0: section menu at the top of the right column. Finds the primary-menu item whose own page
 * or one of whose submenu pages is the current page ($gcNavKey) and lists that section
 * (e.g. "About the Journal" or "For Authors"). Nothing is shown on pages outside the menu.
 * Uses $navigationMenu from load_menu, $gcUrlBase and $gcNavKey from the theme plugin.
 *}
{if $navigationMenu && $gcUrlBase && $gcNavKey}
	{assign var="gcSection" value=null}
	{foreach from=$navigationMenu->menuTree item=gcAssignment}
		{if $gcSection || !$gcAssignment->navigationMenuItem->getIsDisplayed() || !$gcAssignment->navigationMenuItem->getIsChildVisible()}{continue}{/if}
		{assign var="gcKey" value=$gcAssignment->navigationMenuItem->getUrl()|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
		{if $gcKey == $gcNavKey}{assign var="gcSection" value=$gcAssignment}{/if}
		{foreach from=$gcAssignment->children item=gcKid}
			{assign var="gcKey" value=$gcKid->navigationMenuItem->getUrl()|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
			{if $gcKid->navigationMenuItem->getIsDisplayed() && $gcKey == $gcNavKey}{assign var="gcSection" value=$gcAssignment}{/if}
		{/foreach}
	{/foreach}

	{if $gcSection}
		{assign var="gcParentUrl" value=$gcSection->navigationMenuItem->getUrl()}
		<nav class="pkp_block gc-section-nav" aria-label="{$gcSection->navigationMenuItem->getLocalizedTitle()|strip_tags|escape}">
			<h2 class="title">{$gcSection->navigationMenuItem->getLocalizedTitle()}</h2>
			<div class="content">
				<ul>
					{assign var="gcParentKey" value=$gcParentUrl|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
					{assign var="gcParentDup" value=false}
					{foreach from=$gcSection->children item=gcKid}
						{if $gcKid->navigationMenuItem->getUrl()|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':'' == $gcParentKey}{assign var="gcParentDup" value=true}{/if}
					{/foreach}
					{if $gcParentUrl && $gcParentUrl != '#' && !$gcParentDup}
						{assign var="gcKey" value=$gcParentKey}
						<li{if $gcKey == $gcNavKey} class="is-active"{/if}><a href="{$gcParentUrl}"{if $gcKey == $gcNavKey} aria-current="page"{/if}>{$gcSection->navigationMenuItem->getLocalizedTitle()}</a></li>
					{/if}
					{foreach from=$gcSection->children item=gcKid}
						{if !$gcKid->navigationMenuItem->getIsDisplayed()}{continue}{/if}
						{assign var="gcKidUrl" value=$gcKid->navigationMenuItem->getUrl()}
						{assign var="gcKey" value=$gcKidUrl|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
						<li{if $gcKey == $gcNavKey} class="is-active"{/if}><a href="{$gcKidUrl}"{if $gcKey == $gcNavKey} aria-current="page"{/if}>{$gcKid->navigationMenuItem->getLocalizedTitle()}</a></li>
						{if $gcKey == 'about/submissions'}
							<li class="gc-section-nav__submit"><a href="{url page="submission"}">{translate key="plugins.themes.gcass.nav.submitArticle"} <span aria-hidden="true">→</span></a></li>
						{/if}
					{/foreach}
				</ul>
			</div>
		</nav>
	{else}
		{* Thaiszia 2.8.0: flat menu – show the whole journal menu *}
		<nav class="pkp_block gc-section-nav" aria-label="{$currentContext->getLocalizedName()|escape}">
			<h2 class="title">Thaiszia</h2>
			<div class="content">
				<ul>
					{foreach from=$navigationMenu->menuTree item=gcAssignment}
						{if !$gcAssignment->navigationMenuItem->getIsDisplayed()}{continue}{/if}
						{assign var="gcItemUrl" value=$gcAssignment->navigationMenuItem->getUrl()}
						{if !$gcItemUrl || $gcItemUrl|strpos:$gcUrlBase !== 0}{continue}{/if}
						{assign var="gcKey" value=$gcItemUrl|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
						{if $gcKey == '' || $gcKey == 'index'}{continue}{/if}
						<li{if $gcKey == $gcNavKey} class="is-active"{/if}><a href="{$gcItemUrl}"{if $gcKey == $gcNavKey} aria-current="page"{/if}>{$gcAssignment->navigationMenuItem->getLocalizedTitle()}</a></li>
					{/foreach}
				</ul>
			</div>
		</nav>
	{/if}
{/if}
