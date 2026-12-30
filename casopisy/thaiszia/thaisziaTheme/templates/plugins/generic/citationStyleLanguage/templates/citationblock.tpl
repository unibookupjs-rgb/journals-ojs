{**
 * Thaiszia 1.1.0: taken over from the GC theme.
 * plugins/themes/thaisziaTheme/templates/plugins/generic/citationStyleLanguage/templates/citationblock.tpl
 *
 * Copy of the Citation Style Language plugin block (plugin commit 5613aca, OJS 3.5.0-5).
 * Changes: anchor id "thz-citation" (target of the "Cite article" button), design labels,
 * export icon. All plugin markup, data attributes and links are unchanged.
 *}
{* How to cite *}
{if $citation}
	<div class="item citation" id="thz-citation">
		<section class="sub_item citation_display">
			<h2 class="label">
				{translate key="plugins.themes.thaiszia.citation"}
			</h2>
			<div class="value">
				<div id="citationOutput" role="region" aria-live="polite">
					{$citation}
				</div>
				<div class="citation_formats">
					<button class="citation_formats_button label" aria-controls="cslCitationFormats" aria-expanded="false" data-csl-dropdown="true">
						<svg class="thz-icon" viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false"><path d="M12 15V4m0 0L8 8m4-4 4 4M5 13v6h14v-6" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
						<span>{translate key="plugins.themes.thaiszia.exportCitation"}</span>
					</button>
					<div id="cslCitationFormats" class="citation_formats_list" aria-hidden="true">
						<ul class="citation_formats_styles">
							{foreach from=$citationStyles item="citationStyle"}
								<li>
									<a
											rel="nofollow"
											aria-controls="citationOutput"
											href="{url page="citationstylelanguage" op="get" path=$citationStyle.id params=$citationArgs}"
											data-load-citation
											data-json-href="{url page="citationstylelanguage" op="get" path=$citationStyle.id params=$citationArgsJson}"
									>
										{$citationStyle.title|escape}
									</a>
								</li>
							{/foreach}
						</ul>
						{if count($citationDownloads)}
							<div class="label">
								{translate key="submission.howToCite.downloadCitation"}
							</div>
							<ul class="citation_formats_styles">
								{foreach from=$citationDownloads item="citationDownload"}
									<li>
										<a href="{url page="citationstylelanguage" op="download" path=$citationDownload.id params=$citationArgs}">
											<span class="fa fa-download"></span>
											{$citationDownload.title|escape}
										</a>
									</li>
								{/foreach}
							</ul>
						{/if}
					</div>
				</div>
			</div>
		</section>
	</div>
{/if}
