{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/footer.tpl
 * GC 1.1.0: copy of the OJS 3.5.0-5 footer – four columns, university, publisher and OJS/PKP notice, PKP logo removed.
 * (original path: templates/frontend/components/footer.tpl)
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @brief Common site frontend footer.
 *
 * @uses $isFullWidth bool Should this page be displayed without sidebars? This
 *       represents a page-level override, and doesn't indicate whether or not
 *       sidebars have been configured for thesite.
 *
 * @hook Templates::Common::Sidebar []
 * @hook Templates::Common::Footer::PageFooter []
 *}

	</div><!-- pkp_structure_main -->

	{* Sidebars *}
	{if empty($isFullWidth)}
		{* 1.2.0: section menu (About the Journal / For Authors …) at the top of the right column *}
		{capture assign="gcSectionNavCode"}{load_menu name="primary" id="gcSectionNav" path="frontend/components/gcSectionNav.tpl"}{/capture}
		{capture assign="thzFactsBox"}
			{* Thaiszia 2.8.0: right column – current issue cover, one submit button, ISSN + indexing + contact *}
			<div class="pkp_block thz-side">
				{if $thzCurrentIssueId}
					<a class="thz-side__issue" href="{url page="issue" op="view" path=$thzCurrentIssueId}">
						{if $thzCurrentIssueCover}<img src="{$thzCurrentIssueCover|escape}" alt="">{/if}
						<span class="thz-side__issue-label">{translate key="plugins.themes.thaiszia.side.currentIssue"}</span>
						<span class="thz-side__issue-title">{$thzCurrentIssueTitle|escape}</span>
					</a>
				{/if}
				<a class="thz-side__submit" href="{url page="submission"}">{translate key="plugins.themes.gcass.hero.submitGo"} <span aria-hidden="true">→</span></a>
				<dl class="thz-side__facts">
					{if $gcPrintIssn}<div><dt>ISSN</dt><dd>{$gcPrintIssn|escape}</dd></div>{/if}
					{if $gcOnlineIssn}<div><dt>eISSN</dt><dd>{$gcOnlineIssn|escape}</dd></div>{/if}
					{if $gcIndexing}<div><dt>{translate key="plugins.themes.gcass.indexing.label"}</dt><dd>{foreach from=$gcIndexing item=gcIdx name=gcIdxL}{$gcIdx.label|escape}{if !$smarty.foreach.gcIdxL.last}<br>{/if}{/foreach}</dd></div>{/if}
					{if $gcContactEmail}<div><dt>E-mail</dt><dd><a href="mailto:{$gcContactEmail|escape}">{$gcContactEmail|escape}</a></dd></div>{/if}
				</dl>
			</div>
		{/capture}
		{capture assign="sidebarCode"}{$thzFactsBox}{call_hook name="Templates::Common::Sidebar"}{/capture}
		{if $sidebarCode|strip:''}
			<div class="pkp_structure_sidebar left" role="complementary">
				{$sidebarCode}
			</div><!-- pkp_sidebar.left -->
		{/if}
	{/if}
</div><!-- pkp_structure_content -->

<div class="pkp_structure_footer_wrapper gc-footer-wrap" role="contentinfo">
	<a id="pkp_content_footer"></a>

	{* 1.1.0: four columns (journal · journal links · for authors · contact), cathedral silhouette,
	   navy bottom bar with the university, publisher and the OJS/PKP notice. No PKP logo. *}
	{assign var="gcLang" value=$currentLocale|truncate:2:""}
	<div class="pkp_structure_footer gc-footer-cols">
		<div class="gc-footer-col gc-footer-col--about">
			<h2 class="gc-footer-col__title">{$currentJournal->getLocalizedName()|default:$siteTitle|escape}</h2>
			<p>{translate key="plugins.themes.gcass.footer.about"}</p>
			<div class="gc-footer-logos">
				<a class="gc-footer-logo" href="https://www.upjs.sk/"><img src="{$gcThemeUrl}/images/{if $gcLang == 'en'}logo-upjs-en.png{else}logo-upjs-sk.png{/if}" alt="{translate|escape key="plugins.themes.gcass.footer.university"}" width="216" height="50"></a>
			</div>
		</div>
		<div class="gc-footer-col">
			<h2 class="gc-footer-col__title">{translate key="plugins.themes.gcass.footer.journal"}</h2>
			<ul>
				<li><a href="{url page="about"}">{translate key="plugins.themes.gcass.home.aboutTitle"}</a></li>
				<li><a href="{url page="issue" op="current"}">{translate key="plugins.themes.gcass.currentIssue"}</a></li>
				<li><a href="{url page="issue" op="archive"}">{translate key="plugins.themes.gcass.archive"}</a></li>
				<li><a href="{url page="editorial-board"}">{translate key="plugins.themes.gcass.footer.board"}</a></li>
				<li><a href="{url page="lajos-thaisz"}">Lajos Thaisz</a></li>
				<li><a href="{url page="subscription"}">{translate key="plugins.themes.gcass.footer.subscription"}</a></li>
				<li><a href="{url page="about" op="privacy"}">{translate key="plugins.themes.gcass.footer.privacy"}</a></li>
				<li><a href="https://journals.upjs.sk/">{translate key="plugins.themes.gcass.footer.portal"}</a></li>
			</ul>
		</div>
		<div class="gc-footer-col">
			<h2 class="gc-footer-col__title">{translate key="plugins.themes.gcass.footer.authors"}</h2>
			<ul>
				<li><a href="{url page="about" op="submissions"}">{translate key="plugins.themes.gcass.home.guidelines"}</a></li>
				<li><a href="{url page="about" op="editorialPolicies"}">{translate key="plugins.themes.gcass.footer.review"}</a></li>
				<li><a href="{url page="submission"}">{translate key="plugins.themes.gcass.nav.submitArticle"}</a></li>
			</ul>
		</div>
		<div class="gc-footer-col">
			<h2 class="gc-footer-col__title">{translate key="plugins.themes.gcass.footer.contact"}</h2>
			{if $gcMailingAddress}
				<p>{$gcMailingAddress|escape|nl2br}</p>
			{/if}
			{if $currentJournal && $currentJournal->getData('contactEmail')}
				<p><a href="mailto:{$currentJournal->getData('contactEmail')|escape}">{$currentJournal->getData('contactEmail')|escape}</a></p>
			{/if}
			<p><a href="{url page="about" op="contact"}">{translate key="plugins.themes.gcass.footer.contactPage"} <span aria-hidden="true">→</span></a></p>
		</div>

		{if $pageFooter}
			<div class="pkp_footer_content gc-footer-extra">
				{$pageFooter}
			</div>
		{/if}
	</div>

	<div class="gc-footer-bar">
		<div class="gc-container gc-footer-bar__inner">
			<p class="gc-footer-bar__org">{translate key="plugins.themes.gcass.footer.university"} · {translate key="plugins.themes.gcass.footer.faculty"} – {translate key="plugins.themes.gcass.footer.publisher"}</p>
			<p class="gc-footer-bar__ojs">{translate key="plugins.themes.gcass.footer.ojs"}</p>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
