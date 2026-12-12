{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/search.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="common.search"}
{if !$heading}{assign var="heading" value="h2"}{/if}

<div class="page page_search">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="common.search"}
	<div class="mb-6">
		<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.searchEyebrow"}</p>
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="common.search"}</h1>
	</div>

	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-4 sm:p-6 mb-8">
		{capture name="searchFormUrl"}{url escape=false}{/capture}
		{assign var=formUrlParameters value=[]}
		{$smarty.capture.searchFormUrl|parse_url:$smarty.const.PHP_URL_QUERY|default:""|parse_str:$formUrlParameters}
		<form class="cmp_form space-y-5" method="get" action="{$smarty.capture.searchFormUrl|strtok:"?"|escape}" role="search">
			{foreach from=$formUrlParameters key=paramKey item=paramValue}
				<input type="hidden" name="{$paramKey|escape}" value="{$paramValue|escape}"/>
			{/foreach}

			<div class="search_input">
				<label class="block text-sm font-semibold text-maroon-900 dark:text-ivory-50 mb-2" for="query">
					{translate key="search.searchFor"}
				</label>
				{block name=searchQuery}
					<input type="text" id="query" name="query" value="{$query|escape}" class="query w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500" placeholder="{translate|escape key="common.search"}">
				{/block}
			</div>

			<fieldset class="search_advanced border border-border-subtle dark:border-gold-500/15 rounded-lg p-4 sm:p-5">
				<legend class="px-2 text-sm font-semibold text-maroon-900 dark:text-gold-300">{translate key="search.advancedFilters"}</legend>
				<div class="grid gap-4 sm:grid-cols-2">
					<div class="date_range grid gap-4">
						<div class="from">
							{capture assign="dateFromLegend"}{translate key="search.dateFrom"}{/capture}
							<div class="text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">{$dateFromLegend|escape}</div>
							<div class="ay-date-select flex flex-wrap gap-2">{html_select_date_a11y legend=$dateFromLegend prefix="dateFrom" time=$dateFrom start_year=$yearStart end_year=$yearEnd}</div>
						</div>
						<div class="to">
							{capture assign="dateFromTo"}{translate key="search.dateTo"}{/capture}
							<div class="text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">{$dateFromTo|escape}</div>
							<div class="ay-date-select flex flex-wrap gap-2">{html_select_date_a11y legend=$dateFromTo prefix="dateTo" time=$dateTo start_year=$yearStart end_year=$yearEnd}</div>
						</div>
					</div>
					<div class="author space-y-4">
						<div>
							<label class="label block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2" for="authors">
								{translate key="search.author"}
							</label>
							{block name=searchAuthors}
								<input type="text" id="authors" name="authors" value="{$authors|escape}" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
							{/block}
						</div>
						{if $searchableContexts}
							<div>
								<label class="label label_contexts block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2" for="searchJournal">
									{translate key="search.journal"}
								</label>
								<select name="searchJournal" id="searchJournal" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
									<option></option>
									{foreach from=$searchableContexts item="searchableContext"}
										<option value="{$searchableContext->id}" {if $searchJournal == $searchableContext->id}selected{/if}>
											{$searchableContext->name|escape}
										</option>
									{/foreach}
								</select>
							</div>
						{/if}
					</div>
				</div>
				{call_hook name="Templates::Search::SearchResults::AdditionalFilters"}
			</fieldset>

			<div class="submit">
				<button class="submit btn-glossy-gold inline-flex items-center justify-center gap-2 min-h-[44px] px-5 py-2.5 rounded-md font-semibold focus:outline-none focus:ring-2 focus:ring-gold-300" type="submit">
					<i class="bx bx-search" aria-hidden="true"></i>
					<span>{translate key="common.search"}</span>
				</button>
			</div>
		</form>
	</div>

	{call_hook name="Templates::Search::SearchResults::PreResults"}

	<h2 class="pkp_screen_reader">{translate key="search.searchResults"}</h2>

	{if !$results->wasEmpty()}
		{assign var="count" value=$results->count}
		<div class="pkp_screen_reader" role="status">
			{if $results->count > 1}
				{translate key="search.searchResults.foundPlural" count=$results->count}
			{else}
				{translate key="search.searchResults.foundSingle"}
			{/if}
		</div>
	{/if}

	<ul class="search_results space-y-4 list-none p-0 m-0">
		{iterate from=results item=result}
			<li>
				{include file="frontend/objects/article_summary.tpl" article=$result.publishedSubmission journal=$result.journal showDatePublished=true hideGalleys=true heading="h3"}
			</li>
		{/iterate}
	</ul>

	{if $results->wasEmpty()}
		<div role="status">
			{if $error}
				{include file="frontend/components/notification.tpl" type="error" message=$error|escape}
			{else}
				{include file="frontend/components/notification.tpl" type="notice" messageKey="search.noResults"}
			{/if}
		</div>
	{else}
		<div class="cmp_pagination mt-8">
			{page_info iterator=$results}
			{page_links anchor="results" iterator=$results name="search" query=$query searchJournal=$searchJournal authors=$authors dateFromMonth=$dateFromMonth dateFromDay=$dateFromDay dateFromYear=$dateFromYear dateToMonth=$dateToMonth dateToDay=$dateToDay dateToYear=$dateToYear}
		</div>
	{/if}

	{block name=searchSyntaxInstructions}{/block}
</div>

{include file="frontend/components/footer.tpl"}
