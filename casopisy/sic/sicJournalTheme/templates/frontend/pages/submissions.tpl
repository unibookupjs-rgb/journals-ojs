{**
 * plugins/themes/sicJournalTheme/templates/frontend/pages/submissions.tpl
 *
 * SIC "Podmienky publikácie / Terms of publication": Author Guidelines from the journal settings
 * (Settings > Workflow > Submission > Author Guidance). Headings "I. …", "II. …" (h2) can be collapsed
 * (js/gcass.js). Links to the licence and submission pages at the end.
 *}
{capture assign="sicTitle"}{translate key="plugins.themes.sicJournal.terms"}{/capture}
{include file="frontend/components/header.tpl" pageTitleTranslated=$sicTitle}

<div class="page page_submissions">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$sicTitle}
	<h1>
		{$sicTitle}
		{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}
	</h1>
	<div class="author_guidelines sic-terms" id="authorGuidelines" data-sic-terms>
		{$currentContext->getLocalizedData('authorGuidelines')}
	</div>
	<p class="sic-terms__links">
		<a class="sic-btn" href="{url page="licencne-podmienky"}">{translate key="plugins.themes.sicJournal.licenceTerms"}</a>
		<a class="sic-btn sic-btn--fill" href="{url page="zasielanie-prispevku"}">{translate key="plugins.themes.sicJournal.submit"}</a>
	</p>
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
