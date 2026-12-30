{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/gcPrimaryMenu.tpl
 *
 * 1.2.0: primary navigation of the Geographia Cassoviensis theme (loaded with
 * {load_menu name="primary" path="frontend/components/gcPrimaryMenu.tpl"}).
 *  - "Home" link first (theme text, SK/EN)
 *  - a parent item opens its own page (its URL, or the first submenu page when the parent has
 *    no URL); the submenu opens on hover (desktop) and is listed under the parent on mobile
 *  - after the "Submissions" item a "Submit an article" link (new submission) is added
 * Uses $navigationMenu, $id, $ulClass, $liClass from load_menu.
 *}
{if $navigationMenu}
	<ul id="{$id|escape}" class="{$ulClass|escape} pkp_nav_list gc-menu">
		<li class="gc-menu__home{if !$gcNavKey || $gcNavKey == 'index'} is-active{/if}">
			<a href="{url page="index"}">{translate key="plugins.themes.gcass.nav.home"}</a>
		</li>
		{foreach key=field item=gcAssignment from=$navigationMenu->menuTree}
			{assign var="gcItem" value=$gcAssignment->navigationMenuItem}
			{if !$gcItem->getIsDisplayed()}{continue}{/if}
			{assign var="gcHasKids" value=false}
			{assign var="gcFirstKidUrl" value=""}
			{if $gcItem->getIsChildVisible()}
				{foreach from=$gcAssignment->children item=gcKid}
					{if $gcKid->navigationMenuItem->getIsDisplayed()}
						{assign var="gcHasKids" value=true}
						{if !$gcFirstKidUrl}{assign var="gcFirstKidUrl" value=$gcKid->navigationMenuItem->getUrl()}{/if}
					{/if}
				{/foreach}
			{/if}
			{assign var="gcItemUrl" value=$gcItem->getUrl()}
			{if !$gcItemUrl || $gcItemUrl == '#'}{assign var="gcItemUrl" value=$gcFirstKidUrl}{/if}
			<li class="{$liClass|escape}{if $gcHasKids} gc-menu__parent{/if}">
				<a href="{$gcItemUrl|default:'#'}"{if $gcHasKids} aria-haspopup="true"{/if}>
					{$gcItem->getLocalizedTitle()}
				</a>
				{if $gcHasKids}
					<ul class="dropdown-menu">
						{foreach from=$gcAssignment->children item=gcKid}
							{if !$gcKid->navigationMenuItem->getIsDisplayed()}{continue}{/if}
							{assign var="gcKidUrl" value=$gcKid->navigationMenuItem->getUrl()}
							<li class="{$liClass|escape}">
								<a href="{$gcKidUrl}">{$gcKid->navigationMenuItem->getLocalizedTitle()}</a>
							</li>
							{if $gcKidUrl|regex_replace:'#^.*/about/submissions/?$#':'GC_SUBMISSIONS' == 'GC_SUBMISSIONS'}
								<li class="{$liClass|escape} gc-menu__submit">
									<a href="{url page="submission"}">{translate key="plugins.themes.gcass.nav.submitArticle"}</a>
								</li>
							{/if}
						{/foreach}
					</ul>
				{/if}
			</li>
		{/foreach}
	</ul>
{/if}
