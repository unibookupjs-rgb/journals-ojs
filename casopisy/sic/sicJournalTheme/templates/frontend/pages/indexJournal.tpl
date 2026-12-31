{**
 * plugins/themes/sicJournalTheme/templates/frontend/pages/indexJournal.tpl
 *
 * SIC home page: current issue (cover, first articles, link to the whole issue) · about the journal and
 * publication dates · author guidelines, archive and editorial office.
 * Highlights and announcements stay supported.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal sic-home">
	{call_hook name="Templates::Index::journal"}

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{if $issue}
		{capture assign="sicIssueUrl"}{url page="issue" op="view" path=$issue->getBestIssueId()}{/capture}
		<a id="homepageIssue"></a>
		<section class="sic-current">
			<div class="sic-current__cover">{include file="frontend/components/gcIssueCover.tpl" gcCoverLink=$sicIssueUrl}</div>
			<div class="sic-current__main">
				<div class="sic-head">
					<h2>{translate key="plugins.themes.gcass.currentIssue"}</h2>
					<p>{include file="frontend/components/gcIssueIdentification.tpl"}{if $issue->getDatePublished()}, {translate key="plugins.themes.sicJournal.publishedOn" date=$issue->getDatePublished()|date_format:$dateFormatShort}{/if}</p>
				</div>
				{include file="frontend/objects/gcIssueArticles.tpl" sicLimit=$sicHomeArticles gcArticleHeading="h3"}
				<p class="sic-current__more"><a class="sic-btn sic-btn--fill" href="{$sicIssueUrl}">{translate key="plugins.themes.gcass.issue.whole"} <span aria-hidden="true">→</span></a></p>
			</div>
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	<section class="sic-about">
		<div class="sic-about__inner">
			<div class="sic-about__text">
				<h2>{translate key="plugins.themes.gcass.home.aboutTitle"}</h2>
				{$gcAboutText|strip_unsafe_html}
				<p><a class="sic-more" href="{url page="about"}">{translate key="plugins.themes.sicJournal.moreInfo"} <span aria-hidden="true">→</span></a></p>
			</div>
			<div>
				<h2>{translate key="plugins.themes.sicJournal.dates.title"}</h2>
				<dl class="sic-table">
					{foreach from=['spring','autumn','special','periodicity','price'] item=sicRow}
						<div><dt>{translate key="plugins.themes.sicJournal.dates.`$sicRow`"}</dt><dd>{translate key="plugins.themes.sicJournal.dates.`$sicRow`.value"}</dd></div>
					{/foreach}
					{if $gcOnlineIssn}<div><dt>ISSN</dt><dd>{$gcOnlineIssn|escape}</dd></div>{/if}
				</dl>
			</div>
		</div>
	</section>

	<section class="sic-three">
		<div>
			<h2>{translate key="plugins.themes.gcass.home.guidelines"}</h2>
			<p>{translate key="plugins.themes.sicJournal.home.guidelines"}</p>
			<p><a class="sic-more" href="{url page="about" op="submissions"}">{translate key="plugins.themes.sicJournal.terms"} <span aria-hidden="true">→</span></a></p>
		</div>
		<div>
			<h2>{translate key="plugins.themes.sicJournal.home.archiveTitle"}</h2>
			<p>{translate key="plugins.themes.sicJournal.home.archive"}</p>
			<p><a class="sic-more" href="{url page="issue" op="archive"}">{translate key="plugins.themes.gcass.archive"} <span aria-hidden="true">→</span></a></p>
		</div>
		<div>
			<h2>{translate key="plugins.themes.gcass.facts.address"}</h2>
			<p><strong>{translate key="plugins.themes.sicJournal.office"}</strong><br>{$gcMailingAddress|escape|nl2br}</p>
			{if $gcContactEmail}<p><a class="sic-more" href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a></p>{/if}
		</div>
	</section>
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
