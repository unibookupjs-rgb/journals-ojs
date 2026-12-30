{**
 * plugins/themes/thaisziaTheme/templates/frontend/objects/article_details.tpl
 *
 * Article landing page body (overrides templates/frontend/objects/article_details.tpl).
 *
 * Layout per the approved design:
 *   eyebrow (section) · title · authors + affiliations · meta row (published, pages, language, DOI)
 *   desktop:  [ abstract · keywords · references · … ]  [ actions | side menu · citation · details ]
 *   mobile:   actions (PDF, Cite) → abstract … → citation · details
 *
 * The action block (.gc-article__actions) is a separate element placed BEFORE the main
 * text in the source order; the bibliographic/citation column (.entry_details) stays AFTER it.
 * CSS grid puts both in the right column on desktop. All native data, hooks and
 * plugin outputs of the Default theme template are preserved.
 *
 * @uses $article Submission
 * @uses $publication Publication
 * @uses $gcAuthors array, $gcAffiliations array, $gcNumberAffiliations bool  (theme plugin)
 * @uses $gcPublicationLanguage string (theme plugin)
 *}
{if !$heading}
	{assign var="heading" value="h3"}
{/if}
{assign var=doiObject value=$article->getCurrentPublication()->getData('doiObject')}
{if $doiObject}
	{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
{/if}
{capture assign="gcDetailsHook"}{call_hook name="Templates::Article::Details"}{/capture}
{assign var="gcHasCitation" value=($gcDetailsHook && strpos($gcDetailsHook, 'gc-citation') !== false)}
{* 1.2.0: licence of the article, or the journal's default licence (Distribution › Licence) *}
{assign var="gcLicenseUrl" value=$publication->getData('licenseUrl')|default:$currentContext->getData('licenseUrl')}
{assign var="gcHasLicense" value=($currentContext->getLocalizedData('licenseTerms') || $gcLicenseUrl)}
{assign var="gcHasSimilar" value=($gcArticlePageFooter && strpos($gcArticlePageFooter, 'articlesBySimilarityList') !== false)}

<article class="obj_article_details gc-article">

	{* Indicate if this is only a preview *}
	{if $publication->getData('status') !== PKP\submission\PKPSubmission::STATUS_PUBLISHED}
		<div class="cmp_notification notice">
			{capture assign="submissionUrl"}{url page="dashboard" op="editorial" workflowSubmissionId=$article->getId()}{/capture}
			{translate key="submission.viewingPreview" url=$submissionUrl}
		</div>
	{* Notification that this is an old version *}
	{elseif $currentPublication->getId() !== $publication->getId()}
		<div class="cmp_notification notice">
			{capture assign="latestVersionUrl"}{url page="article" op="view" path=$article->getBestId()}{/capture}
			{translate key="submission.outdatedVersion"
				datePublished=$publication->getData('datePublished')|date_format:$dateFormatShort
				urlRecentVersion=$latestVersionUrl|escape
			}
		</div>
	{/if}

	{* ---------- Article header ---------- *}
	<header class="gc-article__header">
		{if $section}
			<p class="gc-eyebrow">{$section->getLocalizedTitle()|escape}</p>
		{/if}

		<h1 class="page_title">
			{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
		</h1>

		{if $publication->getLocalizedData('subtitle')}
			<h2 class="subtitle">
				{$publication->getLocalizedSubTitle(null, 'html')|strip_unsafe_html}
			</h2>
		{/if}

		{if $gcAuthors}
			<section class="item authors gc-authors">
				<h2 class="pkp_screen_reader">{translate key="article.authors"}</h2>
				<ul class="authors gc-authors__list">
					{foreach from=$gcAuthors item=gcAuthorItem}
						{assign var="author" value=$gcAuthorItem.author}
						<li>
							{* Active author name: native OJS search filtered by author (search/search?authors=…) *}
							{capture assign="gcAuthorTitle"}{translate key="plugins.themes.gcass.authorArticles" name=$author->getFullName()|escape}{/capture}
							<a class="name gc-author-link" href="{url page="search" op="search" authors=$author->getFullName()}" title="{$gcAuthorTitle|escape}">{$author->getFullName()|escape}</a>
							{if $gcNumberAffiliations && $gcAuthorItem.affiliationIndexes}
								<sup class="gc-authors__ref">{foreach from=$gcAuthorItem.affiliationIndexes item=gcIdx name=gcIdxs}{if !$smarty.foreach.gcIdxs.first},{/if}{$gcIdx}{/foreach}</sup>
							{/if}
							{assign var=authorUserGroup value=$userGroupsById[$author->getData('userGroupId')]}
							{if $authorUserGroup && $authorUserGroup->showTitle}
								<span class="userGroup">{$authorUserGroup->getLocalizedData('name')|escape}</span>
							{/if}
							{if $author->getData('orcid')}
								<span class="orcid">
									{if $author->hasVerifiedOrcid()}{$orcidIcon}{else}{$orcidUnauthenticatedIcon}{/if}
									<a href="{$author->getData('orcid')|escape}" target="_blank" rel="noopener">
										{$author->getOrcidDisplayValue()|escape}
									</a>
								</span>
							{/if}
						</li>
					{/foreach}
				</ul>
				{if $gcAffiliations}
					<ul class="gc-authors__affiliations">
						{foreach from=$gcAffiliations item=gcAff name=gcAffs}
							<li class="affiliation">
								{if $gcNumberAffiliations}<sup>{$smarty.foreach.gcAffs.iteration}</sup>{/if}
								<span>{$gcAff.name|escape}</span>
								{if $gcAff.ror}<a href="{$gcAff.ror|escape}">{$rorIdIcon}</a>{/if}
							</li>
						{/foreach}
					</ul>
				{/if}
			</section>
		{/if}

		{* Meta row: published · pages · language · DOI *}
		<dl class="gc-meta">
			{if $publication->getData('datePublished')}
				<div class="gc-meta__item">
					<dt>{translate key="plugins.themes.gcass.published"}</dt>
					<dd>{$firstPublication->getData('datePublished')|date_format:$dateFormatShort}</dd>
				</div>
			{/if}
			{if $publication->getData('pages')}
				<div class="gc-meta__item">
					<dt>{translate key="plugins.themes.gcass.pages"}</dt>
					<dd>{$publication->getData('pages')|escape}</dd>
				</div>
			{/if}
			{if $gcPublicationLanguage}
				<div class="gc-meta__item">
					<dt>{translate key="plugins.themes.gcass.language"}</dt>
					<dd>{$gcPublicationLanguage|escape}</dd>
				</div>
			{/if}
			{if $doiObject}
				<div class="gc-meta__item gc-meta__item--doi item doi">
					<dt>{translate key="doi.readerDisplayName"}</dt>
					<dd class="value"><a href="{$doiUrl}">{$doiUrl}</a></dd>
				</div>
				{assign var="gcDoi" value=$doiObject->getData('doi')}
			{/if}
		</dl>
		{* 1.3.0: citations from OpenAlex in their own row under the article details – count, what OpenAlex draws on,
		   and an expandable list of citing works (loaded in the browser from api.openalex.org by the article DOI) *}
		{if $gcDoi}
			<div class="gc-cites" data-doi="{$gcDoi|escape}" data-show="{translate|escape key="plugins.themes.gcass.citedByShow"}" data-hide="{translate|escape key="plugins.themes.gcass.citedByHide"}">
				<h2 class="gc-cites__label">{translate key="plugins.themes.gcass.citations"}</h2>
				<div class="gc-cites__row">
					<button type="button" class="gc-cites__n" aria-expanded="false" aria-controls="gc-citedby" disabled><span class="gc-cites__num">…</span><span class="gc-cites-arrow" aria-hidden="true"></span></button>
					<span class="gc-cites__db"><strong>{translate key="plugins.themes.gcass.citationsSource"}</strong><span class="gc-cites__src">{translate key="plugins.themes.gcass.citationsSources"}</span></span>
					<button type="button" class="gc-cites__toggle" aria-expanded="false" aria-controls="gc-citedby" hidden></button>
				</div>
				<div class="gc-citedby" id="gc-citedby" hidden>
					<h3 class="gc-citedby__title">{translate key="plugins.themes.gcass.citedByTitle"}</h3>
					<ol class="gc-citedby__list"></ol>
				</div>
			</div>
			<script>
			(function () {
				var root = document.querySelector('.gc-cites');
				if (!root || !window.fetch) { return; }
				var nBtn = root.querySelector('.gc-cites__n');
				var num = root.querySelector('.gc-cites__num');
				var tBtn = root.querySelector('.gc-cites__toggle');
				var box = root.querySelector('.gc-citedby');
				var list = root.querySelector('.gc-citedby__list');
				var mail = '{$gcContactEmail|escape:"javascript"}';
				var q = mail ? '&mailto=' + encodeURIComponent(mail) : '';
				var api = 'https://api.openalex.org/works';
				function fail() { num.textContent = '–'; }
				function setOpen(open) {
					if (open) { box.removeAttribute('hidden'); } else { box.setAttribute('hidden', ''); }
					nBtn.setAttribute('aria-expanded', open ? 'true' : 'false');
					tBtn.setAttribute('aria-expanded', open ? 'true' : 'false');
					tBtn.textContent = root.getAttribute(open ? 'data-hide' : 'data-show');
				}
				fetch(api + '/doi:' + encodeURI(root.getAttribute('data-doi')) + '?select=id,cited_by_count' + q)
					.then(function (r) { return r.ok ? r.json() : null; })
					.then(function (w) {
						if (!w || typeof w.cited_by_count !== 'number') { return fail(); }
						num.textContent = String(w.cited_by_count);
						if (!w.cited_by_count) { return; }
						var id = String(w.id).split('/').pop();
						return fetch(api + '?filter=cites:' + id + '&per-page=100&sort=publication_year:desc&select=display_name,doi,id,publication_year,authorships,primary_location' + q)
							.then(function (r) { return r.ok ? r.json() : null; })
							.then(function (c) {
								if (!c || !c.results || !c.results.length) { return; }
								c.results.forEach(function (x) {
									var li = document.createElement('li');
									var a = document.createElement('a');
									a.href = x.doi || x.id; a.target = '_blank'; a.rel = 'noopener';
									a.textContent = x.display_name || x.doi || x.id;
									var names = (x.authorships || []).map(function (au) { return au.author && au.author.display_name; }).filter(Boolean);
									var src = x.primary_location && x.primary_location.source ? x.primary_location.source.display_name : '';
									var meta = document.createElement('span');
									meta.className = 'gc-citedby__meta';
									meta.textContent = [names.slice(0, 3).join(', ') + (names.length > 3 ? ' et al.' : ''), src, x.publication_year].filter(Boolean).join(' · ');
									li.appendChild(a); li.appendChild(meta); list.appendChild(li);
								});
								nBtn.disabled = false; nBtn.classList.add('is-ready');
								tBtn.removeAttribute('hidden');
								setOpen(false);
								nBtn.addEventListener('click', function () { setOpen(box.hasAttribute('hidden')); });
								tBtn.addEventListener('click', function () { setOpen(box.hasAttribute('hidden')); });
							});
					}).catch(fail);
			})();
			</script>
		{/if}
	</header>

	<div class="row gc-article__body">

		{* ---------- Actions (before the text in source order = before the abstract on mobile) ---------- *}
		<div class="gc-article__actions">
			{if $primaryGalleys}
				<div class="item galleys">
					<h2 class="pkp_screen_reader">{translate key="submission.downloads"}</h2>
					<ul class="value galleys_links">
						{foreach from=$primaryGalleys item=galley name=gcGalleys}
							<li>
								{if $galley->isPdfGalley()}{capture assign="gcGalleyLabel"}{translate key="plugins.themes.gcass.downloadPdf"}{assign var="gcLangNote" value=$galley->getGalleyLabel()|replace:$galley->getLabel():""}{if $gcLangNote}<span class="gc-btn__note">{$gcLangNote|escape}</span>{/if}<span class="gc-btn__icon" aria-hidden="true">↓</span>{/capture}{else}{assign var="gcGalleyLabel" value=""}{/if}
								{if $smarty.foreach.gcGalleys.first}
									{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency') gcLabel=$gcGalleyLabel gcClass="gc-btn gc-btn--primary"}
								{else}
									{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency') gcLabel=$gcGalleyLabel gcClass="gc-btn gc-btn--outline"}
								{/if}
							</li>
						{/foreach}
					</ul>
				</div>
			{/if}
			{if $supplementaryGalleys}
				<div class="item galleys">
					<h3 class="pkp_screen_reader">{translate key="submission.additionalFiles"}</h3>
					<ul class="value supplementary_galleys_links">
						{foreach from=$supplementaryGalleys item=galley}
							<li>
								{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley isSupplementary="1" gcLabel="" gcClass="gc-btn gc-btn--outline"}
							</li>
						{/foreach}
					</ul>
				</div>
			{/if}
			{if $gcHasCitation}
				<p class="gc-article__cite">
					<a class="gc-btn gc-btn--outline" href="#gc-citation">{translate key="plugins.themes.gcass.cite"}</a>
				</p>
			{/if}
		</div>

		{* ---------- Main text ---------- *}
		<div class="main_entry">

			{* Abstract *}
			{if $publication->getLocalizedData('abstract')}
				<section class="item abstract">
					<h2 class="label">{translate key="plugins.themes.gcass.abstract"}</h2>
					{$publication->getLocalizedData('abstract')|strip_unsafe_html}
				</section>
			{/if}

			{* Keywords *}
			{if !empty($publication->getLocalizedData('keywords'))}
				<section class="item keywords">
					<h2 class="label">{translate key="plugins.themes.gcass.keywords"}</h2>
					<ul class="value gc-keywords">
						{foreach name="keywords" from=$publication->getLocalizedData('keywords') item="keyword"}
							{* Active keyword: all articles of the journal with exactly this keyword (search/search?keyword=…, see GcassThemePlugin::keywordSearch) *}
							{capture assign="gcKeywordTitle"}{translate key="plugins.themes.gcass.keywordArticles" keyword=$keyword.name|escape}{/capture}
							<li><a class="gc-keyword-link" href="{url page="search" op="search" keyword=$keyword.name}" title="{$gcKeywordTitle|escape}">{$keyword.name|escape}</a></li>
						{/foreach}
					</ul>
				</section>
			{/if}

			{call_hook name="Templates::Article::Main"}

			{* Usage statistics chart *}
			{if $activeTheme && $activeTheme->getOption('displayStats') != 'none'}
				{$activeTheme->displayUsageStatsGraph($article->getId())}
				<section class="item downloads_chart">
					<h2 class="label">{translate key="plugins.themes.default.displayStats.downloads"}</h2>
					<div class="value">
						<canvas class="usageStatsGraph" data-object-type="Submission" data-object-id="{$article->getId()|escape}"></canvas>
						<div class="usageStatsUnavailable" data-object-type="Submission" data-object-id="{$article->getId()|escape}">
							{translate key="plugins.themes.default.displayStats.noStats"}
						</div>
					</div>
				</section>
			{/if}

			{* References *}
			{if count($parsedCitations) || (string) $publication->getData('citationsRaw')}
				<section class="item references">
					<h2 class="label">{translate key="plugins.themes.gcass.references"}</h2>
					<div class="value">
						{if count($parsedCitations)}
							{foreach from=$parsedCitations item="parsedCitation"}
								<p>{$parsedCitation->getCitationWithLinks()|strip_unsafe_html} {call_hook name="Templates::Article::Details::Reference" citation=$parsedCitation}</p>
							{/foreach}
						{else}
							{$publication->getData('citationsRaw')|escape|nl2br}
						{/if}
					</div>
				</section>
			{/if}

			{* Author biographies *}
			{assign var="hasBiographies" value=0}
			{foreach from=$publication->getData('authors') item=author}
				{if $author->getLocalizedData('biography')}
					{assign var="hasBiographies" value=$hasBiographies+1}
				{/if}
			{/foreach}
			{if $hasBiographies}
				<section class="item author_bios">
					<h2 class="label">
						{if $hasBiographies > 1}{translate key="submission.authorBiographies"}{else}{translate key="submission.authorBiography"}{/if}
					</h2>
					<ul class="authors">
						{foreach from=$publication->getData('authors') item=author}
							{if $author->getLocalizedData('biography')}
								<li class="sub_item">
									<div class="label">
										{if $author->getLocalizedAffiliationNamesAsString()}
											{capture assign="authorName"}{$author->getFullName()|escape}{/capture}
											{capture assign="authorAffiliations"} {$author->getLocalizedAffiliationNamesAsString(null, ', ')|escape} {/capture}
											{translate key="submission.authorWithAffiliation" name=$authorName affiliation=$authorAffiliations}
										{else}
											{$author->getFullName()|escape}
										{/if}
									</div>
									<div class="value">{$author->getLocalizedData('biography')|strip_unsafe_html}</div>
								</li>
							{/if}
						{/foreach}
					</ul>
				</section>
			{/if}

			{* Data Availability Statement *}
			{if $publication->getLocalizedData('dataAvailability')}
				<section class="item dataAvailability" id="data-availability-statement">
					<h2 class="label">{translate key="submission.dataAvailability"}</h2>
					{$publication->getLocalizedData('dataAvailability')|strip_unsafe_html}
				</section>
			{/if}
		</div><!-- .main_entry -->

		{* ---------- Side column: menu · citation · bibliographic details · licence ---------- *}
		<div class="entry_details">

			<nav class="gc-article__menu" aria-label="{translate|escape key="plugins.themes.gcass.articleMenu"}">
				<ul>
					<li><a href="#gc-biblio">{translate key="plugins.themes.gcass.bibliographicDetails"}</a></li>
					{if $gcHasLicense}<li><a href="#gc-license">{translate key="plugins.themes.gcass.license"}</a></li>{/if}
					{if $gcHasSimilar}<li><a href="#articlesBySimilarityList">{translate key="plugins.themes.gcass.relatedArticles"}</a></li>{/if}
				</ul>
			</nav>

			{* Citation (Citation Style Language plugin) and other plugin output of this hook *}
			{$gcDetailsHook}

			{* Bibliographic details *}
			<section class="item gc-biblio" id="gc-biblio">
				<h2 class="label">{translate key="plugins.themes.gcass.bibliographicDetails"}</h2>
				<dl class="gc-biblio__list">
					{if $issue}
						<div class="sub_item issue">
							<dt>{translate key="issue.issue"}</dt>
							<dd><a class="title" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">{$issue->getIssueIdentification()|escape}</a></dd>
						</div>
					{/if}
					{if $section}
						<div class="sub_item">
							<dt>{translate key="section.section"}</dt>
							<dd>{$section->getLocalizedTitle()|escape}</dd>
						</div>
					{/if}
					{if $publication->getData('datePublished')}
						<div class="sub_item published">
							<dt>{translate key="plugins.themes.gcass.published"}</dt>
							<dd>
								{if $firstPublication->getId() === $publication->getId()}
									{$firstPublication->getData('datePublished')|date_format:$dateFormatShort}
								{else}
									{translate key="submission.updatedOn" datePublished=$firstPublication->getData('datePublished')|date_format:$dateFormatShort dateUpdated=$publication->getData('datePublished')|date_format:$dateFormatShort}
								{/if}
							</dd>
						</div>
					{/if}
					{if $doiObject}
						<div class="sub_item doi">
							<dt>{translate key="doi.readerDisplayName"}</dt>
							<dd><a href="{$doiUrl}">{$doiUrl}</a></dd>
						</div>
					{/if}
					{foreach from=$pubIdPlugins item=pubIdPlugin}
						{if $pubIdPlugin->getPubIdType() == 'doi'}{continue}{/if}
						{assign var=pubId value=$publication->getStoredPubId($pubIdPlugin->getPubIdType())}
						{if $pubId}
							<div class="sub_item pubid">
								<dt>{$pubIdPlugin->getPubIdDisplayType()|escape}</dt>
								<dd>
									{if $pubIdPlugin->getResolvingURL($currentJournal->getId(), $pubId)|escape}
										<a id="pub-id::{$pubIdPlugin->getPubIdType()|escape}" href="{$pubIdPlugin->getResolvingURL($currentJournal->getId(), $pubId)|escape}">{$pubIdPlugin->getResolvingURL($currentJournal->getId(), $pubId)|escape}</a>
									{else}
										{$pubId|escape}
									{/if}
								</dd>
							</div>
						{/if}
					{/foreach}
					{if $categories}
						<div class="sub_item">
							<dt>{translate key="category.category"}</dt>
							<dd>
								<ul class="categories">
									{foreach from=$categories item=category}
										<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="category" path=$category->getPath()|escape}">{$category->getLocalizedTitle()|escape}</a></li>
									{/foreach}
								</ul>
							</dd>
						</div>
					{/if}
				</dl>

				{if count($article->getPublishedPublications()) > 1}
					<div class="sub_item versions">
						<h3 class="label">{translate key="submission.versions"}</h3>
						<ul class="value">
							{foreach from=array_reverse($article->getPublishedPublications()) item=iPublication}
								{capture assign="name"}{translate key="submission.versionIdentity" datePublished=$iPublication->getData('datePublished')|date_format:$dateFormatShort version=$iPublication->getData('version')}{/capture}
								<li>
									{if $iPublication->getId() === $publication->getId()}
										{$name}
									{elseif $iPublication->getId() === $currentPublication->getId()}
										<a href="{url page="article" op="view" path=$article->getBestId()}">{$name}</a>
									{else}
										<a href="{url page="article" op="view" path=$article->getBestId()|to_array:"version":$iPublication->getId()}">{$name}</a>
									{/if}
								</li>
							{/foreach}
						</ul>
					</div>
				{/if}
			</section>

			{* Licensing info *}
			{if $gcHasLicense}
				<section class="item copyright" id="gc-license">
					<h2 class="label">{translate key="plugins.themes.gcass.license"}</h2>
					<p class="gc-oa-badge gc-oa-badge--small"><span class="gc-oa-badge__lock" aria-hidden="true"></span>Open Access</p>
					{if !$publication->getData('licenseUrl') && $gcLicenseUrl}
						{if $gcLicenseUrl|regex_replace:'#.*by-nc-nd/4\.0.*#':'GC_CC' == 'GC_CC'}
							<a href="{$gcLicenseUrl|escape}" rel="license" class="gc-cc-badge"><img src="https://licensebuttons.net/l/by-nc-nd/4.0/88x31.png" alt="CC BY-NC-ND 4.0" width="88" height="31"></a>
							<p class="gc-license-note">{translate key="plugins.themes.gcass.oa.articleNote"}</p>
						{else}
							<p><a href="{$gcLicenseUrl|escape}" rel="license">{$gcLicenseUrl|escape}</a></p>
						{/if}
					{/if}
					{if $publication->getData('licenseUrl')}
						{if $ccLicenseBadge}
							{if $publication->getLocalizedData('copyrightHolder')}
								<p>{translate|escape key="submission.copyrightStatement" copyrightHolder=$publication->getLocalizedData('copyrightHolder') copyrightYear=$publication->getData('copyrightYear')}</p>
							{/if}
							{$ccLicenseBadge}
						{else}
							<a href="{$publication->getData('licenseUrl')|escape}" class="copyright">
								{if $publication->getLocalizedData('copyrightHolder')}
									{translate|escape key="submission.copyrightStatement" copyrightHolder=$publication->getLocalizedData('copyrightHolder') copyrightYear=$publication->getData('copyrightYear')}
								{else}
									{translate key="submission.license"}
								{/if}
							</a>
						{/if}
					{/if}
					{$currentContext->getLocalizedData('licenseTerms')}
				</section>
			{/if}
		</div><!-- .entry_details -->
	</div><!-- .row -->
</article>
