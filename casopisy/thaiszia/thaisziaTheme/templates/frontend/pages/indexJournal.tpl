{**
 * plugins/themes/thaisziaTheme/templates/frontend/pages/indexJournal.tpl
 *
 * Thaiszia – journal home page (overrides templates/frontend/pages/indexJournal.tpl, OJS 3.5.0-5).
 * The scope, specimen sheet and facts strip are in header.tpl, the namesake band in footer.tpl.
 * Main column: current issue (cover + numbered table of contents), announcements, additional content.
 *
 * @hook Templates::Index::journal []
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal thz-home">

	{call_hook name="Templates::Index::journal"}

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{if $issue}
		<section class="current_issue thz-issue">
			<a id="homepageIssue"></a>
			<div class="thz-sec-head">
				<h2>{translate key="journal.currentIssue"}</h2>
				<p>
					<strong>{$issue->getIssueIdentification()|escape}</strong>
					{if $issue->getDatePublished()}<span> · {translate key="submissions.published"}: {$issue->getDatePublished()|date_format:$dateFormatLong}</span>{/if}
				</p>
			</div>
			<div class="thz-issue__body">
				<div class="thz-issue__cover">
					{assign var=thzCover value=$issue->getLocalizedCoverImageUrl()}
					<a href="{url op="view" page="issue" path=$issue->getBestIssueId()}">
						{if $thzCover}
							<img src="{$thzCover|escape}" alt="{$issue->getLocalizedCoverImageAltText()|default:''|escape}">
						{else}
							<span class="thz-cover">
								<span class="thz-cover__top"><span class="thz-cover__t">THAISZIA</span><span class="thz-cover__s">Journal of Botany</span></span>
								<svg viewBox="0 0 150 180" fill="none" stroke="currentColor" stroke-width="1.2" aria-hidden="true" focusable="false"><path d="M75 175 C72 120 78 70 75 10"/><path d="M75 140 C55 132 40 118 28 100 M75 140 C95 132 110 118 122 100 M75 100 C58 93 46 82 36 66 M75 100 C92 93 104 82 114 66 M75 62 C64 56 56 47 50 36 M75 62 C86 56 94 47 100 36"/></svg>
								<span class="thz-cover__v">{$issue->getIssueIdentification()|escape}</span>
							</span>
						{/if}
					</a>
					{foreach from=$issueGalleys item=galley}
						<p class="thz-issue__galley">{include file="frontend/objects/galley_link.tpl" parent=$issue purchaseFee=$currentJournal->getData('purchaseIssueFee') purchaseCurrency=$currentJournal->getData('currency')}</p>
					{/foreach}
				</div>
				<div class="thz-toc">
					{foreach name=sections from=$publishedSubmissions item=section}
						{if $section.articles}
							{if $section.title}<h3 class="thz-toc__section">{$section.title|escape}</h3>{/if}
							<ol class="cmp_article_list articles thz-toc__list">
								{foreach from=$section.articles item=article}
									<li>{include file="frontend/objects/article_summary.tpl" heading="h4"}</li>
								{/foreach}
							</ol>
						{/if}
					{/foreach}
				</div>
			</div>
			<p class="thz-buttons">
				<a class="thz-btn thz-btn--line" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">{translate key="journal.viewAllIssues"}</a>
			</p>
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	{if $additionalHomeContent}
		<div class="additional_content">
			{$additionalHomeContent}
		</div>
	{/if}
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
