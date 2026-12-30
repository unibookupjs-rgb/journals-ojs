{**
 * plugins/themes/thaisziaTheme/templates/frontend/components/footer.tpl
 *
 * Thaiszia – footer (overrides templates/frontend/components/footer.tpl, OJS 3.5.0-5).
 * Sidebar: theme blocks (journal, open access, indexed in) followed by the OJS sidebar blocks
 * (Settings > Website > Appearance > Sidebar). Home page: namesake band (Lajos Thaisz).
 * Footer: journal, links, authors, contact; bottom bar with university, publisher and the OJS/PKP notice.
 *
 * @hook Templates::Common::Sidebar []
 * @hook Templates::Common::Footer::PageFooter []
 *}

	</div><!-- pkp_structure_main -->

	{* Sidebars *}
	{if empty($isFullWidth)}
		{capture assign="thzSidebarHook"}{call_hook name="Templates::Common::Sidebar"}{/capture}
		<div class="pkp_structure_sidebar left thz-sidebar" role="complementary">
			{$thzSidebarHook}

			{if $currentContext}
				<div class="pkp_block thz-block">
					<h2 class="title">{translate key="plugins.themes.thaiszia.block.journal"}</h2>
					<div class="content">
						<dl class="thz-dl">
							{if $currentContext->getData('publisherInstitution')}
								<dt>{translate key="plugins.themes.thaiszia.block.publisher"}</dt><dd>{$currentContext->getData('publisherInstitution')|escape}</dd>
							{/if}
							<dt>{translate key="plugins.themes.thaiszia.block.issuedBy"}</dt><dd>{translate key="plugins.themes.thaiszia.garden"}</dd>
							<dt>{translate key="plugins.themes.thaiszia.block.frequency"}</dt><dd>{translate key="plugins.themes.thaiszia.twoIssues"}</dd>
							{if $thzPrintIssn}<dt>ISSN</dt><dd>{$thzPrintIssn|escape} ({translate key="plugins.themes.thaiszia.print"}){if $thzOnlineIssn}<br>{$thzOnlineIssn|escape} (online){/if}</dd>{elseif $thzOnlineIssn}<dt>ISSN</dt><dd>{$thzOnlineIssn|escape} (online)</dd>{/if}
						</dl>
					</div>
				</div>
				{if $thzLicence}
					<div class="pkp_block thz-block">
						<h2 class="title">Open access</h2>
						<div class="content thz-oa">
							<span class="thz-oa__icon" aria-hidden="true">OA</span>
							<p>{translate key="plugins.themes.thaiszia.block.oaText" licence=$thzLicence|escape}</p>
						</div>
					</div>
				{/if}
				{if $thzIndexing}
					<div class="pkp_block thz-block">
						<h2 class="title">{translate key="plugins.themes.thaiszia.block.indexed"}</h2>
						<div class="content">
							<ul class="thz-chips">
								{foreach from=$thzIndexing item=thzDb}<li>{$thzDb|escape}</li>{/foreach}
							</ul>
						</div>
					</div>
				{/if}
			{/if}
		</div><!-- pkp_sidebar.left -->
	{/if}
</div><!-- pkp_structure_content -->

{if $thzIsHome}
	<section class="thz-namesake">
		<div class="thz-wrap thz-namesake__inner">
			<svg class="thz-namesake__icon" viewBox="0 0 150 180" fill="none" stroke="currentColor" stroke-width="1.4" aria-hidden="true" focusable="false"><path d="M75 175 C72 120 78 70 75 10"/><path d="M75 140 C55 132 40 118 28 100 M75 140 C95 132 110 118 122 100 M75 100 C58 93 46 82 36 66 M75 100 C92 93 104 82 114 66 M75 62 C64 56 56 47 50 36 M75 62 C86 56 94 47 100 36"/></svg>
			<div>
				<p class="thz-kicker">{translate key="plugins.themes.thaiszia.namesake.kicker"}</p>
				<h2 class="thz-namesake__name">Lajos Thaisz</h2>
				<p class="thz-namesake__years">1867 – 1937</p>
			</div>
			<div><p class="thz-namesake__text">{translate key="plugins.themes.thaiszia.namesake.text"}</p>
				<p class="thz-namesake__more"><a href="{url page="lajos-thaisz"}">{translate key="plugins.themes.thaiszia.namesake.more"} <span aria-hidden="true">→</span></a></p></div>
		</div>
	</section>
{/if}

<div class="pkp_structure_footer_wrapper thz-footer" role="contentinfo">
	<a id="pkp_content_footer"></a>
	<div class="pkp_structure_footer thz-wrap thz-footer__cols">
		<div class="thz-footer__about">
			<p class="thz-footer__title">{translate key="plugins.themes.thaiszia.title"}</p>
			<p class="thz-footer__subtitle">{translate key="plugins.themes.thaiszia.subtitle"}</p>
			<p>{translate key="plugins.themes.thaiszia.footer.about"}</p>
			<p class="thz-footer__logos">
				<a href="https://www.upjs.sk/"><img src="{$thzThemeUrl}/images/{if $thzLang == 'sk'}logo-upjs-sk.png{else}logo-upjs-en.png{/if}" width="216" height="50" alt="{translate|escape key="plugins.themes.thaiszia.university"}"></a>
			</p>
		</div>
		<div>
			<h2 class="thz-footer__h">{translate key="plugins.themes.thaiszia.footer.journal"}</h2>
			<ul>
				<li><a href="{url page="about"}">{translate key="about.aboutContext"}</a></li>
				<li><a href="{url page="editorial-board"}">{translate key="plugins.themes.thaiszia.footer.board"}</a></li>
				<li><a href="{url page="lajos-thaisz"}">Lajos Thaisz</a></li>
				<li><a href="{url page="subscription"}">{translate key="plugins.themes.thaiszia.footer.subscription"}</a></li>
				<li><a href="{url page="issue" op="current"}">{translate key="journal.currentIssue"}</a></li>
				<li><a href="{url page="issue" op="archive"}">{translate key="navigation.archives"}</a></li>
				<li><a href="{url page="announcement"}">{translate key="announcement.announcements"}</a></li>
				<li><a href="{url page="about" op="privacy"}">{translate key="manager.setup.privacyStatement"}</a></li>
			</ul>
		</div>
		<div>
			<h2 class="thz-footer__h">{translate key="plugins.themes.thaiszia.footer.authors"}</h2>
			<ul>
				<li><a href="{url page="about" op="submissions"}">{translate key="about.submissions"}</a></li>
				<li><a href="{url page="submission"}">{translate key="plugins.themes.thaiszia.submit"}</a></li>
				<li><a href="https://journals.upjs.sk/">{translate key="plugins.themes.thaiszia.portal"}</a></li>
			</ul>
		</div>
		<div>
			<h2 class="thz-footer__h">{translate key="plugins.themes.thaiszia.footer.contact"}</h2>
			{if $thzMailingAddress}
				<p>{$thzMailingAddress|escape|nl2br}</p>
			{else}
				<p>{translate key="plugins.themes.thaiszia.garden"}<br>Mánesova 23<br>043 52 Košice</p>
			{/if}
			{if $thzContactEmail}<p><a href="mailto:{$thzContactEmail|escape}">{$thzContactEmail|escape}</a></p>{/if}
			<p><a href="{url page="about" op="contact"}">{translate key="plugins.themes.thaiszia.footer.contactPage"} <span aria-hidden="true">→</span></a></p>
		</div>
		{if $pageFooter}
			<div class="pkp_footer_content thz-footer__extra">{$pageFooter}</div>
		{/if}
	</div>
	<div class="thz-footer__bar">
		<div class="thz-wrap thz-footer__bar-inner">
			<p>© {$smarty.now|date_format:"Y"} {translate key="plugins.themes.thaiszia.university"} · {translate key="plugins.themes.thaiszia.publisher"}</p>
			<p>{translate key="plugins.themes.thaiszia.footer.ojs"}</p>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
