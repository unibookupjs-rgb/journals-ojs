{**
 * plugins/themes/atsJournalTheme/templates/frontend/pages/submissions.tpl
 *
 * "Podmienky publikácie / Terms of publication": Author Guidelines from the journal settings
 * (Settings > Workflow > Submission > Author Guidance). Headings (h2) can be collapsed
 * (js/gcass.js). Links to the peer review and submission pages at the end.
 *}
{capture assign="atsTitle"}{translate key="plugins.themes.atsJournal.terms"}{/capture}
{include file="frontend/components/header.tpl" pageTitleTranslated=$atsTitle}

<div class="page page_submissions">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$atsTitle}
	<h1>
		{$atsTitle}
		{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}
	</h1>
	<div class="author_guidelines ats-terms" id="authorGuidelines" data-ats-terms>
		{$currentContext->getLocalizedData('authorGuidelines')}
	</div>
	<p class="ats-terms__links">
		<a class="ats-btn" href="{url page="recenzne-konanie"}">{translate key="plugins.themes.atsJournal.review"}</a>
		<a class="ats-btn ats-btn--fill" href="{url page="zasielanie-prispevku"}">{translate key="plugins.themes.atsJournal.submit"}</a>
	</p>
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
