{**
 * plugins/themes/upjsPortalTheme/templates/frontend/pages/indexSite.tpl
 *
 * Portál vedeckých časopisov UPJŠ – portal home page (overrides templates/frontend/pages/indexSite.tpl).
 * Data: $journals (OJS) + values prepared in UpjsPortalThemePlugin::getPortalData().
 * Works without JavaScript: view switch and field filter are links (?view=odbory, ?odbor=code).
 *}
{include file="frontend/components/header.tpl"}

{capture assign="upIndexUrl"}{url page="index"}{/capture}

<div class="page_index_site up-home">

	{* ---------- Banner ---------- *}
	<section class="up-banner up-banner--{$upBannerMode|escape}" aria-labelledby="up-hero-title">
		<div class="up-container up-banner__inner">
			<div class="up-banner__text">
				<p class="up-banner__eyebrow">{$upEyebrow|escape}</p>
				<h1 class="up-banner__title" id="up-hero-title">{$upHeroTitle|escape}</h1>
				<p class="up-banner__subtitle">{$upHeroSubtitle|escape}</p>
				{if $upHeroTagline}<p class="up-banner__tagline">{$upHeroTagline|escape}</p>{/if}
				<form class="up-search" role="search" method="get" action="{url page="search" op="search"}">
					<label class="pkp_screen_reader" for="up-search-query">{translate key="plugins.themes.upjsPortal.search.label"}</label>
					<span class="up-search__field">
						<svg class="up-search__icon" viewBox="0 0 24 24" width="20" height="20" aria-hidden="true" focusable="false"><circle cx="10.5" cy="10.5" r="6.75" fill="none" stroke="currentColor" stroke-width="2"/><path d="M15.5 15.5 21 21" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
						<input type="search" id="up-search-query" name="query" placeholder="{translate|escape key="plugins.themes.upjsPortal.search.placeholder"}" autocomplete="off">
					</span>
					<button type="submit" class="up-search__button">{translate key="plugins.themes.upjsPortal.search.button"}</button>
				</form>
			</div>
			{if $upMotto}
				<p class="up-banner__motto">
					{foreach from=$upMotto item=upWord}<span>{$upWord|escape}</span>{/foreach}
				</p>
			{/if}
		</div>
	</section>

	{* ---------- Features ---------- *}
	{if $upFeatures}
		<section class="up-features" aria-label="{translate|escape key="plugins.themes.upjsPortal.features.label"}">
			<ul class="up-container up-features__list">
				{foreach from=$upFeatures item=upFeature}
					<li class="up-feature">
						<svg class="up-feature__icon" viewBox="0 0 24 24" width="26" height="26" aria-hidden="true" focusable="false">
							{if $upFeature.icon == 'book'}<path d="M2 5c3-1.5 7-1.5 10 0v15c-3-1.5-7-1.5-10 0zM22 5c-3-1.5-7-1.5-10 0v15c3-1.5 7-1.5 10 0z"/>
							{elseif $upFeature.icon == 'doc'}<path d="M6 2h9l4 4v16H6z"/><path d="M14 2v5h5M9 12h7M9 16h7"/>
							{elseif $upFeature.icon == 'people'}<circle cx="9" cy="8" r="3"/><circle cx="17" cy="9" r="2.5"/><path d="M3 20c0-3.5 2.7-6 6-6s6 2.5 6 6M15 20c0-2.5 1.5-4.5 4-4.5 1.2 0 2 .4 2 .4"/>
							{else}<rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 7.5-2"/>{/if}
						</svg>
						<span><b>{$upFeature.title|escape}</b>{if $upFeature.text} <span>{$upFeature.text|escape}</span>{/if}</span>
					</li>
				{/foreach}
			</ul>
		</section>
	{/if}

	{* ---------- Latest issues ---------- *}
	{if $upLatest}
		<section class="up-latest" aria-labelledby="up-latest-title">
			<div class="up-container up-latest__inner">
				<h2 class="up-latest__title" id="up-latest-title">{translate key="plugins.themes.upjsPortal.latest.title"}</h2>
				<ul class="up-latest__list">
					{foreach from=$upLatest item=upJ}
						<li class="up-latest__item">
							<a href="{url journal=$upJ.path page="issue" op="view" path=$upJ.issue.id}">
								{if $upJ.issue.coverUrl}
									<img class="up-latest__cover" src="{$upJ.issue.coverUrl|escape}" alt="" loading="lazy">
								{elseif $upJ.thumbUrl}
									<img class="up-latest__cover" src="{$upJ.thumbUrl|escape}" alt="" loading="lazy">
								{else}
									<span class="up-latest__cover up-latest__cover--empty" style="--up-journal:{$upJ.colour|escape}" aria-hidden="true"></span>
								{/if}
								<span class="up-latest__text">
									<b>{$upJ.name|escape}</b>
									<span class="up-latest__issue">{$upJ.issue.long|escape}{if $upJ.issue.dateFormatted}<span class="up-latest__sep" aria-hidden="true"> · </span><span class="up-latest__date">{$upJ.issue.dateFormatted|escape}</span>{/if}</span>
								</span>
							</a>
						</li>
					{/foreach}
				</ul>
			</div>
		</section>
	{/if}

	{* ---------- Highlights & announcements (native OJS, shown only when used) ---------- *}
	{if $highlights && $highlights->count()}
		<div class="up-container up-native">
			{include file="frontend/components/highlights.tpl" highlights=$highlights}
		</div>
	{/if}
	{if $announcements}
		<div class="up-container up-native up-announcements">
			{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}
		</div>
	{/if}

	{* ---------- Journals ---------- *}
	<div class="up-container up-main" id="up-journals">

		{if $upFieldList}
		<aside class="up-side" aria-label="{translate|escape key="plugins.themes.upjsPortal.fields.title"}">
				<h2 class="up-side__label" id="up-view-label">{translate key="plugins.themes.upjsPortal.view.title"}</h2>
				<ul class="up-seg" aria-labelledby="up-view-label">
					<li><a href="{if $upFilter}{url page="index" odbor=$upFilter anchor="up-journals"}{else}{url page="index" anchor="up-journals"}{/if}"{if $upView == 'az'} aria-current="page" class="is-on"{/if}>{translate key="plugins.themes.upjsPortal.view.az"}</a></li>
					<li><a href="{if $upFilter}{url page="index" view="odbory" odbor=$upFilter anchor="up-journals"}{else}{url page="index" view="odbory" anchor="up-journals"}{/if}"{if $upView == 'odbory'} aria-current="page" class="is-on"{/if}>{translate key="plugins.themes.upjsPortal.view.fields"}</a></li>
				</ul>

				<h2 class="up-side__label" id="up-fields-label">{translate key="plugins.themes.upjsPortal.fields.title"}</h2>
				<ul class="up-fields" aria-labelledby="up-fields-label">
					<li{if !$upFilter} class="is-on"{/if}>
						<a href="{if $upView == 'odbory'}{url page="index" view="odbory" anchor="up-journals"}{else}{url page="index" anchor="up-journals"}{/if}"{if !$upFilter} aria-current="page"{/if}>
							<span>{translate key="plugins.themes.upjsPortal.journals.all"}</span> <small>{$upJournalCount}</small>
						</a>
					</li>
					{foreach from=$upFieldList item=upField}
						<li{if $upFilter == $upField.code} class="is-on"{/if}>
							<a href="{if $upView == 'odbory'}{url page="index" view="odbory" odbor=$upField.code anchor="up-journals"}{else}{url page="index" odbor=$upField.code anchor="up-journals"}{/if}"{if $upFilter == $upField.code} aria-current="page"{/if}>
								<span>{$upField.name|escape}</span> <small>{$upField.count}</small>
							</a>
						</li>
					{/foreach}
				</ul>
		</aside>
		{/if}

		<section class="up-journals" aria-labelledby="up-journals-title">
			<div class="up-journals__head">
				<h2 id="up-journals-title">{translate key="plugins.themes.upjsPortal.journals.title"}</h2>
				<span>
					{if $upFilter}
						{translate key="plugins.themes.upjsPortal.journals.filtered" name=$upFilterName|escape} · <a href="{if $upView == 'odbory'}{url page="index" view="odbory" anchor="up-journals"}{else}{url page="index" anchor="up-journals"}{/if}">{translate key="plugins.themes.upjsPortal.journals.showAll"}</a>
					{elseif $upView == 'odbory'}
						{translate key="plugins.themes.upjsPortal.journals.sortedFields"}
					{else}
						{translate key="plugins.themes.upjsPortal.journals.sortedAz"}
					{/if}
				</span>
			</div>

			{if $upView == 'az' && $upShownCount > 1}
				<nav class="up-az" aria-label="{translate|escape key="plugins.themes.upjsPortal.letters.label"}">
					<ul>
						<li><a class="up-az__all{if !$upFilter} is-on{/if}" href="{url page="index" anchor="up-journals"}"{if !$upFilter} aria-current="page"{/if}>{translate key="plugins.themes.upjsPortal.letters.all"}</a></li>
						{foreach from=$upLetterBar item=upL}
							<li>{if $upL.used}<a href="#{$upL.id}">{$upL.letter|escape}</a>{else}<span aria-hidden="true">{$upL.letter|escape}</span>{/if}</li>
						{/foreach}
					</ul>
				</nav>
			{/if}

			{if !$upGroups}
				<p class="up-empty">{translate key="plugins.themes.upjsPortal.journals.none"}</p>
			{/if}

			{foreach from=$upGroups item=upGroup}
				<h3 class="up-group{if $upView == 'odbory'} up-group--field{/if}" id="{$upGroup.id|escape}">
					<span>{$upGroup.title|escape}</span>{if $upView == 'odbory'} <small>{$upGroup.count}</small>{/if}
				</h3>
				<ul class="up-cards">
					{foreach from=$upGroup.journals item=upJ}
						{capture assign="upJournalUrl"}{url journal=$upJ.path}{/capture}
						<li class="up-card" style="--up-journal:{$upJ.colour|escape}">
							<span class="up-card__stripe" aria-hidden="true"></span>
							<a class="up-card__thumb" href="{$upJournalUrl}" tabindex="-1" aria-hidden="true">
								{if $upJ.thumbUrl}
									<img src="{$upJ.thumbUrl|escape}" alt="" loading="lazy">
								{else}
									<span class="up-card__placeholder"><span>{$upJ.acronym|default:$upJ.letter|escape}</span></span>
								{/if}
							</a>
							<div class="up-card__body">
								{if $upJ.fields || $upJ.faculty || $upJ.printIssn || $upJ.onlineIssn}
									<p class="up-card__meta">
										{strip}
										{foreach from=$upJ.fields item=upF name=upFs}<em>{$upF.name|escape}</em>{if !$smarty.foreach.upFs.last}, {/if}{/foreach}
										{if $upJ.faculty}{if $upJ.fields}<span class="up-dot" aria-hidden="true"> · </span>{/if}<span>{$upJ.faculty|escape}</span>{/if}
										{if $upJ.printIssn}{if $upJ.fields || $upJ.faculty}<span class="up-dot" aria-hidden="true"> · </span>{/if}<span class="up-nowrap">{translate key="plugins.themes.upjsPortal.journal.issn" issn=$upJ.printIssn|escape}</span>{/if}
										{if $upJ.onlineIssn}{if $upJ.fields || $upJ.faculty || $upJ.printIssn}<span class="up-dot" aria-hidden="true"> · </span>{/if}<span class="up-nowrap">{translate key="plugins.themes.upjsPortal.journal.eissn" issn=$upJ.onlineIssn|escape}</span>{/if}
										{/strip}
									</p>
								{/if}
								<h4 class="up-card__title"><a href="{$upJournalUrl}">{$upJ.name|escape}</a></h4>
								{if $upJ.otherName}<p class="up-card__other"{if $upJ.otherLang} lang="{$upJ.otherLang|escape}"{/if}>{$upJ.otherName|escape}</p>{/if}
								{if $upJ.description}<p class="up-card__desc">{$upJ.description|escape}</p>{/if}
							</div>
							<div class="up-card__actions">
								{if $upJ.issue}
									<a class="up-card__primary" href="{url journal=$upJ.path page="issue" op="current"}" aria-label="{translate|escape key="plugins.themes.upjsPortal.journal.currentOf" name=$upJ.name}">{translate key="plugins.themes.upjsPortal.journal.current"}</a>
									<span class="up-card__issue">{$upJ.issue.short|escape}</span>
								{else}
									<a class="up-card__primary" href="{$upJournalUrl}">{translate key="plugins.themes.upjsPortal.journal.visit"}</a>
									<span class="up-card__issue">{translate key="plugins.themes.upjsPortal.journal.noIssue"}</span>
								{/if}
								<span class="up-card__links">
									<a href="{url journal=$upJ.path page="issue" op="archive"}">{translate key="plugins.themes.upjsPortal.journal.archive"}<span class="pkp_screen_reader"> – {$upJ.name|escape}</span></a>
									<a href="{url journal=$upJ.path page="about" op="submissions"}">{translate key="plugins.themes.upjsPortal.journal.guidelines"}<span class="pkp_screen_reader"> – {$upJ.name|escape}</span></a>
								</span>
							</div>
						</li>
					{/foreach}
				</ul>
			{/foreach}
		</section>

		<aside class="up-boxes" aria-label="{translate|escape key="plugins.themes.upjsPortal.features.label"}">
			<div class="up-box up-box--warm">{$upBoxAuthors|strip_unsafe_html}</div>
			<div class="up-box">{$upBoxOpen|strip_unsafe_html}</div>
		</aside>
	</div>

</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
