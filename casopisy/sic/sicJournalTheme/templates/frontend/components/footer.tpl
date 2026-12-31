{**
 * plugins/themes/sicJournalTheme/templates/frontend/components/footer.tpl
 * SIC: section menu of the inner pages, footer with journal data, links and the editorial office,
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
		<div class="pkp_structure_sidebar left sic-side" role="complementary">
			{load_menu name="primary" id="sicSide" path="frontend/components/gcSectionNav.tpl"}
			{call_hook name="Templates::Common::Sidebar"}
		</div><!-- pkp_sidebar.left -->
	{/if}
</div><!-- pkp_structure_content -->

<div class="pkp_structure_footer_wrapper sic-foot" role="contentinfo">
	<a id="pkp_content_footer"></a>
	<div class="gc-container sic-foot__inner">
		<div class="sic-foot__col sic-foot__col--about">
			<h2 class="sic-side__title">Studia Iuridica Cassoviensia</h2>
			<p>{if $gcOnlineIssn}ISSN: {$gcOnlineIssn|escape}<br>{/if}{translate key="plugins.themes.sicJournal.foot.periodicity"}<br>{translate key="plugins.themes.sicJournal.foot.price"}</p>
			<a class="sic-foot__seal" href="http://www.pravo.upjs.sk"><img src="{$gcThemeUrl}/images/pecat-pravf.png" width="84" height="84" alt="{translate|escape key="plugins.themes.sicJournal.faculty"}" loading="lazy"></a>
		</div>
		{load_menu name="primary" id="sicFooter" path="frontend/components/gcSectionNav.tpl"}
		<div class="sic-foot__col">
			<h2 class="sic-side__title">{translate key="plugins.themes.gcass.facts.address"}</h2>
			<p>{$gcMailingAddress|escape|nl2br}</p>
			{if $gcContactEmail}<p><a href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a></p>{/if}
		</div>
		{if $pageFooter}<div class="pkp_footer_content sic-foot__extra">{$pageFooter}</div>{/if}
	</div>
	<div class="sic-foot__bar">
		<div class="gc-container">
			<p>{translate key="plugins.themes.sicJournal.foot.publisher"}</p>
			<p>{translate key="plugins.themes.gcass.footer.ojs"}</p>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
