{**
 * plugins/themes/sicJournalTheme/templates/frontend/pages/search.tpl
 *
 * Copy of templates/frontend/pages/search.tpl (OJS 3.5.0-5). Changes:
 *  - all visible texts come from the theme locale (the Slovak core strings
 *    for the search page are empty in OJS 3.5.0-5, so the page showed English);
 *  - contextual heading: "Články s kľúčovým slovom „…“" (keyword link, ?keyword=…),
 *    "Všetky články autora …" (author link), "Výsledky vyhľadávania: „…“" (typed query);
 *  - visible number of results.
 * Form fields, parameters, hooks and pagination are unchanged.
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @hook Templates::Search::SearchResults::AdditionalFilters []
 * @hook Templates::Search::SearchResults::PreResults []
 *}
{capture assign="gcSearchTitle"}{translate key="plugins.themes.gcass.searchTitle"}{/capture}
{assign var="gcSearchTerm" value=$query|default:""|replace:'"':''|regex_replace:'/^\s+|\s+$/u':''}
{if $gcKeyword}
	{capture assign="gcSearchHeading"}{translate key="plugins.themes.gcass.keywordArticles" keyword=$gcKeyword|escape}{/capture}
{elseif $authors && !$gcSearchTerm}
	{capture assign="gcSearchHeading"}{translate key="plugins.themes.gcass.authorArticles" name=$authors|escape}{/capture}
{elseif $gcSearchTerm}
	{capture assign="gcSearchHeading"}{translate key="plugins.themes.gcass.searchResultsFor" term=$gcSearchTerm|escape}{/capture}
{else}
	{assign var="gcSearchHeading" value=$gcSearchTitle|escape}
{/if}
{include file="frontend/components/header.tpl" pageTitleTranslated=$gcSearchTitle}

{if !$heading}
	{assign var="heading" value="h2"}
{/if}

<div class="page page_search">

	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$gcSearchTitle}
	<h1>
		{$gcSearchHeading}
	</h1>

	{capture name="searchFormUrl"}{url escape=false}{/capture}
	{assign var=formUrlParameters value=[]}{* Prevent Smarty warning *}
	{$smarty.capture.searchFormUrl|parse_url:$smarty.const.PHP_URL_QUERY|default:""|parse_str:$formUrlParameters}
	<form class="cmp_form" method="get" action="{$smarty.capture.searchFormUrl|strtok:"?"|escape}" role="form">
		{foreach from=$formUrlParameters key=paramKey item=paramValue}
			<input type="hidden" name="{$paramKey|escape}" value="{$paramValue|escape}"/>
		{/foreach}

		{* Repeat the label text just so that screen readers have a clear
		   label/input relationship *}
		<div class="search_input">
			<label class="pkp_screen_reader" for="query">
				{translate key="plugins.themes.gcass.searchFor"}
			</label>
			{block name=searchQuery}
				<input type="text" id="query" name="query" value="{$query|escape}" class="query" placeholder="{translate|escape key="plugins.themes.gcass.searchPlaceholder"}">
			{/block}
		</div>

		<fieldset class="search_advanced">
			<legend>
				{translate key="plugins.themes.gcass.advancedFilters"}
			</legend>
			<div class="date_range">
				<div class="from">
					{capture assign="dateFromLegend"}{translate key="plugins.themes.gcass.dateFrom"}{/capture}
					{capture assign="gcYearLabel"}{translate key="plugins.themes.gcass.year"}{/capture}{capture assign="gcMonthLabel"}{translate key="plugins.themes.gcass.month"}{/capture}{capture assign="gcDayLabel"}{translate key="plugins.themes.gcass.day"}{/capture}
					{html_select_date_a11y legend=$dateFromLegend prefix="dateFrom" time=$dateFrom start_year=$yearStart end_year=$yearEnd year_label=$gcYearLabel month_label=$gcMonthLabel day_label=$gcDayLabel}
				</div>
				<div class="to">
					{capture assign="dateFromTo"}{translate key="plugins.themes.gcass.dateTo"}{/capture}
					{html_select_date_a11y legend=$dateFromTo prefix="dateTo" time=$dateTo start_year=$yearStart end_year=$yearEnd year_label=$gcYearLabel month_label=$gcMonthLabel day_label=$gcDayLabel}
				</div>
			</div>
			<div class="author">
				<label class="label" for="authors">
					{translate key="plugins.themes.gcass.searchAuthor"}
				</label>
				{block name=searchAuthors}
					<input type="text" id="authors" name="authors" value="{$authors|escape}">
				{/block}

				{if $searchableContexts}
					<label class="label label_contexts" for="searchJournal">
						{translate key="search.journal"}
					</label>
					<select name="searchJournal" id="searchJournal">
						<option></option>
						{foreach from=$searchableContexts item="searchableContext"}
							<option value="{$searchableContext->id}" {if $searchJournal == $searchableContext->id}selected{/if}>
								{$searchableContext->name|escape}
							</option>
						{/foreach}
					</select>
				{/if}
			</div>
			{call_hook name="Templates::Search::SearchResults::AdditionalFilters"}
		</fieldset>

		<div class="submit">
			<button class="submit" type="submit">{translate key="plugins.themes.gcass.search"}</button>
		</div>
	</form>

	{call_hook name="Templates::Search::SearchResults::PreResults"}

	<h2 class="pkp_screen_reader">{translate key="plugins.themes.gcass.searchResults"}</h2>

	{* Results pagination *}
	{if !$results->wasEmpty()}
		{assign var="count" value=$results->count}
		<p class="gc-search-count" role="status">{translate key="plugins.themes.gcass.resultsFound" count=$results->count}</p>
	{/if}

	{* Search results, finally! *}
	<ul class="search_results">
		{iterate from=results item=result}
			<li>
				{include file="frontend/objects/article_summary.tpl" article=$result.publishedSubmission journal=$result.journal showDatePublished=true hideGalleys=true heading="h3"}
			</li>
		{/iterate}
	</ul>

	{* No results found *}
	{if $results->wasEmpty()}
		<span role="status">
			{if $error}
				{include file="frontend/components/notification.tpl" type="error" message=$error|escape}
			{else}
				{include file="frontend/components/notification.tpl" type="notice" messageKey="plugins.themes.gcass.noResults"}
			{/if}
		</span>

	{* Results pagination *}
	{else}
		<div class="cmp_pagination">
			{page_info iterator=$results}
			{page_links anchor="results" iterator=$results name="search" query=$query searchJournal=$searchJournal authors=$authors dateFromMonth=$dateFromMonth dateFromDay=$dateFromDay dateFromYear=$dateFromYear dateToMonth=$dateToMonth dateToDay=$dateToDay dateToYear=$dateToYear}
		</div>
	{/if}

	{* Search Syntax Instructions *}
	{block name=searchSyntaxInstructions}{/block}
</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
