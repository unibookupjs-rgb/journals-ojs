{**
 * templates/frontend/components/footer.tpl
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
		{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
		{if $sidebarCode}
			<div class="pkp_structure_sidebar left" role="complementary">
				{$sidebarCode}
			</div><!-- pkp_sidebar.left -->
		{/if}
	{/if}
</div><!-- pkp_structure_content -->

<div class="pkp_structure_footer_wrapper" role="contentinfo">
	<a id="pkp_content_footer"></a>

	<div class="pkp_structure_footer">

		{if $pageFooter}
			<div class="pkp_footer_content">
				{$pageFooter}
			</div>
		{/if}

		{* GC2: logá, vydavateľ a informácia o systéme OJS *}
		{assign var="gc2Lang" value=$currentLocale|truncate:2:""}
		<div class="gc2-footer">
			<div class="gc2-footer__logos">
				<a href="https://www.upjs.sk/" class="gc2-footer__logo"><img src="{$gc2ThemeUrl}/images/{if $gc2Lang == 'en'}logo-upjs-en.png{else}logo-upjs-sk.png{/if}" alt="Univerzita Pavla Jozefa Šafárika v Košiciach" height="48"></a>
				<a href="https://www.upjs.sk/pracoviska/univerzitna-kniznica/" class="gc2-footer__logo"><img src="{$gc2ThemeUrl}/images/logo-uk-sk.png" alt="Univerzitná knižnica UPJŠ" height="40"></a>
				<a href="https://www.upjs.sk/prirodovedecka-fakulta/" class="gc2-footer__logo"><img src="{$gc2ThemeUrl}/images/{if $gc2Lang == 'en'}logo-prif-en.png{else}logo-prif-sk.png{/if}" alt="Prírodovedecká fakulta UPJŠ" height="44"></a>
			</div>
			<p class="gc2-footer__publisher">
				{if $gc2Lang == 'en'}Publisher: ŠafárikPress Publishing House of the University Library, Pavol Jozef Šafárik University in Košice{elseif $gc2Lang == 'cs'}Vydavatel: Vydavatelství ŠafárikPress Univerzitní knihovny UPJŠ{else}Vydavateľ: Vydavateľstvo ŠafárikPress Univerzitnej knižnice UPJŠ{/if}
			</p>
			<p class="gc2-footer__ojs">
				{if $gc2Lang == 'en'}This journal runs on <a href="https://pkp.sfu.ca/software/ojs/">Open Journal Systems (OJS)</a>, open-source software developed by the <a href="https://pkp.sfu.ca/">Public Knowledge Project (PKP)</a>.{elseif $gc2Lang == 'cs'}Časopis využívá systém <a href="https://pkp.sfu.ca/software/ojs/">Open Journal Systems (OJS)</a>, otevřený software vyvinutý organizací <a href="https://pkp.sfu.ca/">Public Knowledge Project (PKP)</a>.{else}Časopis využíva systém <a href="https://pkp.sfu.ca/software/ojs/">Open Journal Systems (OJS)</a>, otvorený softvér vyvinutý organizáciou <a href="https://pkp.sfu.ca/">Public Knowledge Project (PKP)</a>.{/if}
			</p>
		</div>

		<div class="pkp_brand_footer">
			<a href="{url page="about" op="aboutThisPublishingSystem"}">
				<img alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}">
			</a>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
