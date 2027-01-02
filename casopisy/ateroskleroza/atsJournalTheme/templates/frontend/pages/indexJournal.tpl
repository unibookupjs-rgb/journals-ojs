{**
 * plugins/themes/atsJournalTheme/templates/frontend/pages/indexJournal.tpl
 *
 * Ateroskleróza home page: current issue (cover, first articles, link to the whole issue) · about the journal and
 * publication dates · author guidelines, archive and editorial office.
 * Highlights and announcements stay supported.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal ats-home">
	{call_hook name="Templates::Index::journal"}

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{if $issue}
		{capture assign="atsIssueUrl"}{url page="issue" op="view" path=$issue->getBestIssueId()}{/capture}
		<a id="homepageIssue"></a>
		<section class="ats-current">
			<div class="ats-current__cover">{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=$atsIssueUrl}</div>
			<div class="ats-current__main">
				<div class="ats-head">
					<h2>{translate key="plugins.themes.gcass.currentIssue"}</h2>
					<p>{include file="frontend/components/gcIssueIdentification.tpl"}{if $issue->getDatePublished()}, {translate key="plugins.themes.atsJournal.publishedOn" date=$issue->getDatePublished()|date_format:$dateFormatShort}{/if}</p>
				</div>
				{include file="frontend/objects/gcIssueArticles.tpl" atsLimit=$atsHomeArticles gcArticleHeading="h3"}
				<p class="ats-current__more"><a class="ats-btn ats-btn--fill" href="{$atsIssueUrl}">{translate key="plugins.themes.gcass.issue.whole"} <span aria-hidden="true">→</span></a></p>
			</div>
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	<section class="ats-about">
		<div class="ats-about__inner">
			<div class="ats-about__text">
				<h2>{translate key="plugins.themes.gcass.home.aboutTitle"}</h2>
				{$gcAboutText|strip_unsafe_html}
				<p><a class="ats-more" href="{url page="about"}">{translate key="plugins.themes.atsJournal.moreInfo"} <span aria-hidden="true">→</span></a></p>
			</div>
			<div>
				<h2>{translate key="plugins.themes.atsJournal.dates.title"}</h2>
				<dl class="ats-table">
					{foreach from=['publisher','guarantor','periodicity','abbrev','registration','price'] item=atsRow}
						<div><dt>{translate key="plugins.themes.atsJournal.dates.`$atsRow`"}</dt><dd>{translate key="plugins.themes.atsJournal.dates.`$atsRow`.value"}</dd></div>
					{/foreach}
					{if $gcPrintIssn}<div><dt>ISSN</dt><dd>{$gcPrintIssn|escape}</dd></div>{/if}
				</dl>
			</div>
		</div>
	</section>

	<section class="ats-three">
		<div>
			<h2>{translate key="plugins.themes.gcass.home.guidelines"}</h2>
			<p>{translate key="plugins.themes.atsJournal.home.guidelines"}</p>
			<p><a class="ats-more" href="{url page="about" op="submissions"}">{translate key="plugins.themes.atsJournal.terms"} <span aria-hidden="true">→</span></a></p>
		</div>
		<div>
			<h2>{translate key="plugins.themes.atsJournal.home.archiveTitle"}</h2>
			<p>{translate key="plugins.themes.atsJournal.home.archive"}</p>
			<p><a class="ats-more" href="{url page="issue" op="archive"}">{translate key="plugins.themes.gcass.archive"} <span aria-hidden="true">→</span></a><br><a class="ats-more" href="https://www.upjs.sk/lekarska-fakulta/fakulta/casopisy-vydavane-lf/ateroskleroza/archiv/">{translate key="plugins.themes.atsJournal.oldArchive"} <span aria-hidden="true">↗</span></a></p>
		</div>
		<div>
			<h2>{translate key="plugins.themes.gcass.facts.address"}</h2>
			<p><strong>{translate key="plugins.themes.atsJournal.office"}</strong><br>{$gcMailingAddress|escape|nl2br}</p>
			{if $gcContactEmail}<p><a class="ats-more" href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a></p>{/if}
		</div>
	</section>
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
