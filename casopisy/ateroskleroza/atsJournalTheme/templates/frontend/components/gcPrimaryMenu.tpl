{**
 * plugins/themes/atsJournalTheme/templates/frontend/components/gcPrimaryMenu.tpl
 *
 * Primary navigation (load_menu name="primary"): flat list, the current page is marked,
 * the link to the UPJŠ journals portal is shown as a button.
 *}
{if $navigationMenu}
	<ul id="{$id|escape}" class="{$ulClass|escape} pkp_nav_list ats-menu">
		{foreach from=$navigationMenu->menuTree item=gcAssignment}
			{assign var="gcItem" value=$gcAssignment->navigationMenuItem}
			{if !$gcItem->getIsDisplayed()}{continue}{/if}
			{assign var="gcItemUrl" value=$gcItem->getUrl()}
			{assign var="gcKey" value=$gcItemUrl|replace:$gcUrlBase:''|regex_replace:'#[?\#].*$#':''|regex_replace:'#/+$#':''}
			<li class="{$liClass|escape}{if $gcKey == $gcNavKey} is-active{/if}{if $gcItemUrl|strpos:$gcUrlBase !== 0} ats-menu__portal{/if}">
				<a href="{$gcItemUrl|default:'#'}"{if $gcKey == $gcNavKey} aria-current="page"{/if}>{$gcItem->getLocalizedTitle()}{if $gcItemUrl|strpos:$gcUrlBase !== 0} <span aria-hidden="true">↗</span>{/if}</a>
			</li>
		{/foreach}
	</ul>
{/if}
