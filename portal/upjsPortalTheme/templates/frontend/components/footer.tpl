{**
 * plugins/themes/upjsPortalTheme/templates/frontend/components/footer.tpl
 *
 * Portál vedeckých časopisov UPJŠ – footer of all portal pages.
 * Overrides lib/pkp/templates/frontend/components/footer.tpl (same hooks).
 * Content: the site footer from Administration > Site Settings > Appearance (Page footer);
 * when it is empty, a three-column default footer from the theme.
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

<div class="pkp_structure_footer_wrapper up-footer" role="contentinfo">
	<a id="pkp_content_footer"></a>

	<div class="pkp_structure_footer up-container">
		<div class="pkp_footer_content up-footer__content">
			{if $pageFooter}
				{$pageFooter}
			{else}
				{translate key="plugins.themes.upjsPortal.default.footer"}
			{/if}
		</div>

		<div class="up-footer__bottom">
			<span>{translate key="plugins.themes.upjsPortal.footer.copyright" year=$upYear}</span>
			<a class="pkp_brand_footer up-footer__ojs" href="{url page="about" op="aboutThisPublishingSystem"}">{translate key="plugins.themes.upjsPortal.footer.platform"}</a>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
