{**
 * plugins/themes/atsJournalTheme/templates/frontend/components/footer.tpl
 * Ateroskleróza: section menu of the inner pages, footer with journal data, links and the editorial office,
 * dark bar with the publisher and the OJS/PKP notice.
 * (original: lib/pkp templates/frontend/components/footer.tpl)
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @uses $isFullWidth bool Should this page be displayed without sidebars?
 * @hook Templates::Common::Sidebar []
 * @hook Templates::Common::Footer::PageFooter []
 *}

	</div><!-- pkp_structure_main -->

	{if empty($isFullWidth)}
		<div class="pkp_structure_sidebar left ats-side" role="complementary">
			{load_menu name="primary" id="atsSide" path="frontend/components/gcSectionNav.tpl"}
			{call_hook name="Templates::Common::Sidebar"}
		</div><!-- pkp_sidebar.left -->
	{/if}
</div><!-- pkp_structure_content -->

<div class="pkp_structure_footer_wrapper ats-foot" role="contentinfo">
	<a id="pkp_content_footer"></a>
	<div class="gc-container ats-foot__inner">
		<div class="ats-foot__col ats-foot__col--about">
			<h2 class="ats-side__title">{$currentContext->getLocalizedName()|escape}</h2>
			<p>{translate key="plugins.themes.atsJournal.foot.about"}</p>
			<p>{if $gcPrintIssn}ISSN {$gcPrintIssn|escape}<br>{/if}{translate key="plugins.themes.atsJournal.foot.periodicity"}</p>
		</div>
		{load_menu name="primary" id="atsFooter" path="frontend/components/gcSectionNav.tpl"}
		<div class="ats-foot__col">
			<h2 class="ats-side__title">{translate key="plugins.themes.gcass.facts.address"}</h2>
			<p>{$gcMailingAddress|escape|nl2br}</p>
			{if $gcContactEmail}<p><a href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a></p>{/if}
		</div>
		{if $pageFooter}<div class="pkp_footer_content ats-foot__extra">{$pageFooter}</div>{/if}
	</div>
	<div class="ats-foot__bar">
		<div class="gc-container">
			<p>{translate key="plugins.themes.atsJournal.foot.publisher"}</p>
			<p>{translate key="plugins.themes.gcass.footer.ojs"}</p>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
