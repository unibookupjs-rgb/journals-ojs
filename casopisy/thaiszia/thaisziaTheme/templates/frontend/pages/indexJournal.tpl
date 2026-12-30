{**
 * plugins/themes/thaisziaTheme/templates/frontend/pages/indexJournal.tpl
 *
 * Journal home page (overrides templates/frontend/pages/indexJournal.tpl).
 * 1.1.0 (GC2 design, no sidebar): current issue (cover + numbered articles), about the journal
 * (grey band: journal summary + journal details), review process in five steps.
 * 1.2.0: SCImago widget, open access + CC BY-NC-ND section; additional content not shown.
 * Highlights and announcements stay supported.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal gc-home">

	{call_hook name="Templates::Index::journal"}

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{* 1.1.0: current issue – cover left, numbered table of contents right *}
	{if $issue}
		<section class="current_issue gc-home__issue">
			<a id="homepageIssue"></a>
			{include file="frontend/objects/issue_toc.tpl" gcIsHome=true heading="h3"}
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	{* 1.1.0: about the journal (grey band) – journal summary + journal details from the OJS settings *}
	<section class="gc-home__about gc-band-full">
		<div class="gc-home__about-text">
			<p class="gc-kicker">{translate key="plugins.themes.gcass.home.aboutKicker"}</p>
			<h2 class="gc-h2">{translate key="plugins.themes.gcass.home.aboutTitle"}</h2>
			<div class="gc-home__about-body">
				{if $gcAboutText}
					{$gcAboutText|strip_unsafe_html}
				{else}
					<p>{translate key="plugins.themes.gcass.home.aboutFallback"}</p>
				{/if}
			</div>
			<p class="gc-home__about-more"><a class="gc-link-line" href="{url page="about"}">{translate key="plugins.themes.gcass.home.aboutMore"} <span aria-hidden="true">→</span></a></p>
			{* 1.2.0: SCImago Journal & Country Rank widget (official embed) *}
			{if $gcScimagoId}
				<p class="gc-scimago">
					<a href="https://www.scimagojr.com/journalsearch.php?q={$gcScimagoId|escape:"url"}&amp;tip=sid&amp;exact=no" title="SCImago Journal &amp; Country Rank" target="_blank" rel="noopener"><img src="https://www.scimagojr.com/journal_img.php?id={$gcScimagoId|escape:"url"}" alt="SCImago Journal &amp; Country Rank" width="200" height="200" loading="lazy"></a>
				</p>
			{/if}
		</div>
		<div class="gc-home__facts">
			<dl class="gc-facts-table">
				{foreach from=$gcJournalFacts item=gcFact}
					{if $gcFact.class != 'issn'}
						<div class="gc-facts-table__row">
							<dt>{translate key=$gcFact.label}</dt>
							<dd>{if $gcFact.type == 'email'}<a href="mailto:{$gcFact.value|escape}">{$gcFact.value|escape}</a>{else}{$gcFact.value|escape|nl2br}{/if}</dd>
						</div>
					{/if}
				{/foreach}
				<div class="gc-facts-table__row">
					<dt>{translate key="plugins.themes.gcass.home.periodicityLabel"}</dt>
					<dd>{translate key="plugins.themes.gcass.home.periodicity"}</dd>
				</div>
				{if $gcPrintIssn || $gcOnlineIssn}
					<div class="gc-facts-table__row">
						<dt>ISSN</dt>
						<dd>{if $gcPrintIssn}{$gcPrintIssn|escape} (print){/if}{if $gcPrintIssn && $gcOnlineIssn} · {/if}{if $gcOnlineIssn}{$gcOnlineIssn|escape} (online){/if}</dd>
					</div>
				{/if}
			</dl>
		</div>
	</section>

	{* 1.1.0: for authors – review process in five steps *}
	<section class="gc-home__review">
		<div class="gc-home__review-head">
			<div>
				<p class="gc-kicker">{translate key="plugins.themes.gcass.home.reviewKicker"}</p>
				<h2 class="gc-h2">{translate key="plugins.themes.gcass.home.reviewTitle"}</h2>
			</div>
			<p class="gc-buttons">
				<a class="gc-btn gc-btn--outline" href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.home.guidelines"}</a>
				<a class="gc-btn gc-btn--primary" href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.submit"}</a>
			</p>
		</div>
		<ol class="gc-steps">
			{foreach from=[1,2,3,4,5] item=gcStep}
				<li class="gc-steps__item">
					<span class="gc-steps__no" aria-hidden="true">0{$gcStep}</span>
					<span class="gc-steps__title">{translate key="plugins.themes.gcass.home.step`$gcStep`.title"}</span>
					<span class="gc-steps__text">{translate key="plugins.themes.gcass.home.step`$gcStep`.text"}</span>
				</li>
			{/foreach}
		</ol>
	</section>

	{* 1.2.0: open access and the CC BY-NC-ND 4.0 licence explained *}
	<section class="gc-home__oa" aria-labelledby="gc-oa-title">
		<div class="gc-home__oa-text">
			<p class="gc-kicker">{translate key="plugins.themes.gcass.oa.kicker"}</p>
			<h2 class="gc-h2" id="gc-oa-title">{translate key="plugins.themes.gcass.oa.title"}</h2>
			<p>{translate key="plugins.themes.gcass.oa.text"}</p>
			<p class="gc-home__oa-badges">
				<span class="gc-oa-badge"><span class="gc-oa-badge__lock" aria-hidden="true"></span>Open Access</span>
				<a class="gc-cc-badge" href="https://creativecommons.org/licenses/by-nc-nd/4.0/deed.{if $gcLang == 'sk'}sk{else}en{/if}" target="_blank" rel="license noopener"><img src="https://licensebuttons.net/l/by-nc-nd/4.0/88x31.png" alt="CC BY-NC-ND 4.0" width="88" height="31" loading="lazy"></a>
			</p>
			<p class="gc-home__oa-more"><a class="gc-link-line" href="{url page="about"}">{translate key="plugins.themes.gcass.oa.more"} <span aria-hidden="true">→</span></a></p>
		</div>
		<ul class="gc-licence">
			<li class="gc-licence__item"><span class="gc-licence__code">BY</span><span class="gc-licence__title">{translate key="plugins.themes.gcass.oa.by.title"}</span><span class="gc-licence__text">{translate key="plugins.themes.gcass.oa.by.text"}</span></li>
			<li class="gc-licence__item"><span class="gc-licence__code">NC</span><span class="gc-licence__title">{translate key="plugins.themes.gcass.oa.nc.title"}</span><span class="gc-licence__text">{translate key="plugins.themes.gcass.oa.nc.text"}</span></li>
			<li class="gc-licence__item"><span class="gc-licence__code">ND</span><span class="gc-licence__title">{translate key="plugins.themes.gcass.oa.nd.title"}</span><span class="gc-licence__text">{translate key="plugins.themes.gcass.oa.nd.text"}</span></li>
		</ul>
	</section>
	{* "Additional content" from the settings is not shown: the about band above replaces it (1.2.0) *}
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
