{**
 * plugins/themes/thaisziaTheme/templates/frontend/objects/article_details.tpl
 *
 * Thaiszia 1.1.0: layout taken over from the GC theme (journals.upjs.sk/gcass), in Thaiszia colours.
 *
 * Article landing page body (overrides templates/frontend/objects/article_details.tpl).
 *
 * Layout per the approved design:
 *   eyebrow (section) · title · authors + affiliations · meta row (published, pages, language, DOI)
 *   desktop:  [ abstract · keywords · references · … ]  [ actions | side menu · citation · details ]
 *   mobile:   actions (PDF, Cite) → abstract … → citation · details
 *
 * The action block (.thz-article__actions) is a separate element placed BEFORE the main
 * text in the source order; the bibliographic/citation column (.entry_details) stays AFTER it.
 * CSS grid puts both in the right column on desktop. All native data, hooks and
 * plugin outputs of the Default theme template are preserved.
 *
 * @uses $article Submission
 * @uses $publication Publication
 * @uses $thzAuthors array, $thzAffiliations array, $thzNumberAffiliations bool, $thzLicence string  (theme plugin)
 * @uses $thzPublicationLanguage string (theme plugin)
 *}
{if !$heading}
	{assign var="heading" value="h3"}
{/if}
{assign var=doiObject value=$article->getCurrentPublication()->getData('doiObject')}
{if $doiObject}
	{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
{/if}
{capture assign="thzDetailsHook"}{call_hook name="Templates::Article::Details"}{/capture}
{assign var="thzHasCitation" value=($thzDetailsHook && strpos($thzDetailsHook, 'thz-citation') !== false)}
{* licence of the article, or the journal's default licence (Distribution › Licence) *}
{assign var="thzLicenseUrl" value=$publication->getData('licenseUrl')|default:$currentContext->getData('licenseUrl')}
{assign var="thzHasLicense" value=($currentContext->getLocalizedData('licenseTerms') || $thzLicenseUrl)}
{assign var="thzHasSimilar" value=($thzArticlePageFooter && strpos($thzArticlePageFooter, 'articlesBySimilarityList') !== false)}

<article class="obj_article_details thz-article">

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
	<header class="thz-article__header">
		{if $section}
			<p class="thz-eyebrow">{$section->getLocalizedTitle()|escape}</p>
		{/if}

		<h1 class="page_title">
			{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
		</h1>

		{if $publication->getLocalizedData('subtitle')}
			<h2 class="subtitle">
				{$publication->getLocalizedSubTitle(null, 'html')|strip_unsafe_html}
			</h2>
		{/if}

		{if $thzAuthors}
			<section class="item authors thz-authors">
				<h2 class="pkp_screen_reader">{translate key="article.authors"}</h2>
				<ul class="authors thz-authors__list">
					{foreach from=$thzAuthors item=thzAuthorItem}
						{assign var="author" value=$thzAuthorItem.author}
						<li>
							{* Active author name: native OJS search filtered by author (search/search?authors=…) *}
							{capture assign="thzAuthorTitle"}{translate key="plugins.themes.thaiszia.authorArticles" name=$author->getFullName()|escape}{/capture}
							<a class="name thz-author-link" href="{url page="search" op="search" authors=$author->getFullName()}" title="{$thzAuthorTitle|escape}">{$author->getFullName()|escape}</a>
							{if $thzNumberAffiliations && $thzAuthorItem.affiliationIndexes}
								<sup class="thz-authors__ref">{foreach from=$thzAuthorItem.affiliationIndexes item=thzIdx name=thzIdxs}{if !$smarty.foreach.thzIdxs.first},{/if}{$thzIdx}{/foreach}</sup>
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
				{if $thzAffiliations}
					<ul class="thz-authors__affiliations">
						{foreach from=$thzAffiliations item=thzAff name=thzAffs}
							<li class="affiliation">
								{if $thzNumberAffiliations}<sup>{$smarty.foreach.thzAffs.iteration}</sup>{/if}
								<span>{$thzAff.name|escape}</span>
								{if $thzAff.ror}<a href="{$thzAff.ror|escape}">{$rorIdIcon}</a>{/if}
							</li>
						{/foreach}
					</ul>
				{/if}
			</section>
		{/if}

		{* Meta row: published · pages · language · DOI *}
		<dl class="thz-meta">
			{if $publication->getData('datePublished')}
				<div class="thz-meta__item">
					<dt>{translate key="plugins.themes.thaiszia.published"}</dt>
					<dd>{$firstPublication->getData('datePublished')|date_format:$dateFormatShort}</dd>
				</div>
			{/if}
			{if $publication->getData('pages')}
				<div class="thz-meta__item">
					<dt>{translate key="plugins.themes.thaiszia.pages"}</dt>
					<dd>{$publication->getData('pages')|escape}</dd>
				</div>
			{/if}
			{if $thzPublicationLanguage}
				<div class="thz-meta__item">
					<dt>{translate key="plugins.themes.thaiszia.language"}</dt>
					<dd>{$thzPublicationLanguage|escape}</dd>
				</div>
			{/if}
			{if $doiObject}
				<div class="thz-meta__item thz-meta__item--doi item doi">
					<dt>{translate key="doi.readerDisplayName"}</dt>
					<dd class="value"><a href="{$doiUrl}">{$doiUrl}</a></dd>
				</div>
				{assign var="thzDoi" value=$doiObject->getData('doi')}
			{/if}
		</dl>
		{* citations from OpenAlex in their own row under the article details – count, what OpenAlex draws on,
		   and an expandable list of citing works (loaded in the browser from api.openalex.org by the article DOI) *}
		{if $thzDoi}
			<div class="thz-cites" data-doi="{$thzDoi|escape}" data-show="{translate|escape key="plugins.themes.thaiszia.citedByShow"}" data-hide="{translate|escape key="plugins.themes.thaiszia.citedByHide"}">
				<h2 class="thz-cites__label">{translate key="plugins.themes.thaiszia.citations"}</h2>
				<div class="thz-cites__row">
					<button type="button" class="thz-cites__n" aria-expanded="false" aria-controls="thz-citedby" disabled><span class="thz-cites__num">…</span><span class="thz-cites-arrow" aria-hidden="true"></span></button>
					<span class="thz-cites__db"><strong>{translate key="plugins.themes.thaiszia.citationsSource"}</strong><span class="thz-cites__src">{translate key="plugins.themes.thaiszia.citationsSources"}</span></span>
					<button type="button" class="thz-cites__toggle" aria-expanded="false" aria-controls="thz-citedby" hidden></button>
				</div>
				<div class="thz-citedby" id="thz-citedby" hidden>
					<h3 class="thz-citedby__title">{translate key="plugins.themes.thaiszia.citedByTitle"}</h3>
					<ol class="thz-citedby__list"></ol>
				</div>
			</div>
			<script>
			(function () {
				var root = document.querySelector('.thz-cites');
				if (!root || !window.fetch) { return; }
				var nBtn = root.querySelector('.thz-cites__n');
				var num = root.querySelector('.thz-cites__num');
				var tBtn = root.querySelector('.thz-cites__toggle');
				var box = root.querySelector('.thz-citedby');
				var list = root.querySelector('.thz-citedby__list');
				var mail = '{$thzContactEmail|escape:"javascript"}';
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
									meta.className = 'thz-citedby__meta';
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

	<div class="row thz-article__body">

		{* ---------- Actions (before the text in source order = before the abstract on mobile) ---------- *}
		<div class="thz-article__actions">
			{if $primaryGalleys}
				<div class="item galleys">
					<h2 class="pkp_screen_reader">{translate key="submission.downloads"}</h2>
					<ul class="value galleys_links">
						{foreach from=$primaryGalleys item=galley name=thzGalleys}
							<li>
								{if $galley->isPdfGalley()}{capture assign="thzGalleyLabel"}{translate key="plugins.themes.thaiszia.downloadPdf"}{assign var="thzLangNote" value=$galley->getGalleyLabel()|replace:$galley->getLabel():""}{if $thzLangNote}<span class="thz-btn__note">{$thzLangNote|escape}</span>{/if}<span class="thz-btn__icon" aria-hidden="true">↓</span>{/capture}{else}{assign var="thzGalleyLabel" value=""}{/if}
								{if $smarty.foreach.thzGalleys.first}
									{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency') thzLabel=$thzGalleyLabel thzClass="thz-btn thz-btn--primary"}
								{else}
									{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency') thzLabel=$thzGalleyLabel thzClass="thz-btn thz-btn--outline"}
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
								{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley isSupplementary="1" thzLabel="" thzClass="thz-btn thz-btn--outline"}
							</li>
						{/foreach}
					</ul>
				</div>
			{/if}
			{if $thzHasCitation}
				<p class="thz-article__cite">
					<a class="thz-btn thz-btn--outline" href="#thz-citation">{translate key="plugins.themes.thaiszia.cite"}</a>
				</p>
			{/if}
		</div>

		{* ---------- Main text ---------- *}
		<div class="main_entry">

			{* Abstract *}
			{if $publication->getLocalizedData('abstract')}
				<section class="item abstract">
					<h2 class="label">{translate key="plugins.themes.thaiszia.abstract"}</h2>
					{$publication->getLocalizedData('abstract')|strip_unsafe_html}
				</section>
			{/if}

			{* Keywords *}
			{if !empty($publication->getLocalizedData('keywords'))}
				<section class="item keywords">
					<h2 class="label">{translate key="plugins.themes.thaiszia.keywords"}</h2>
					<ul class="value thz-keywords">
						{foreach name="keywords" from=$publication->getLocalizedData('keywords') item="keyword"}
							{* Active keyword: OJS search for the keyword *}
							{capture assign="thzKeywordTitle"}{translate key="plugins.themes.thaiszia.keywordArticles" keyword=$keyword.name|escape}{/capture}
							<li><a class="thz-keyword-link" href="{url page="search" op="search" query=$keyword.name}" title="{$thzKeywordTitle|escape}">{$keyword.name|escape}</a></li>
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
					<h2 class="label">{translate key="plugins.themes.thaiszia.references"}</h2>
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

			<nav class="thz-article__menu" aria-label="{translate|escape key="plugins.themes.thaiszia.articleMenu"}">
				<ul>
					<li><a href="#thz-biblio">{translate key="plugins.themes.thaiszia.bibliographicDetails"}</a></li>
					{if $thzHasLicense}<li><a href="#thz-license">{translate key="plugins.themes.thaiszia.license"}</a></li>{/if}
					{if $thzHasSimilar}<li><a href="#articlesBySimilarityList">{translate key="plugins.themes.thaiszia.relatedArticles"}</a></li>{/if}
				</ul>
			</nav>

			{* Citation (Citation Style Language plugin) and other plugin output of this hook *}
			{$thzDetailsHook}

			{* Bibliographic details *}
			<section class="item thz-biblio" id="thz-biblio">
				<h2 class="label">{translate key="plugins.themes.thaiszia.bibliographicDetails"}</h2>
				<dl class="thz-biblio__list">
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
							<dt>{translate key="plugins.themes.thaiszia.published"}</dt>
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
			{if $thzHasLicense}
				<section class="item copyright" id="thz-license">
					<h2 class="label">{translate key="plugins.themes.thaiszia.license"}</h2>
					<p class="thz-oa-badge thz-oa-badge--small"><span class="thz-oa-badge__lock" aria-hidden="true"></span>Open Access</p>
					{if !$publication->getData('licenseUrl') && $thzLicenseUrl}
						<p class="thz-license-note">
							{if $thzLicence}<a href="{$thzLicenseUrl|escape}" rel="license" class="thz-cc">{$thzLicence|escape}</a>{/if}
							{translate key="plugins.themes.thaiszia.oa.articleNote" url=$thzLicenseUrl|escape}
						</p>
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
