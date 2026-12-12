{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/issueArchive.tpl
 *}
{capture assign="pageTitle"}
	{if $prevPage}
		{translate key="archive.archivesPageNumber" pageNumber=$prevPage+1}
	{else}
		{translate key="archive.archives"}
	{/if}
{/capture}
{include file="frontend/components/header.tpl" pageTitleTranslated=$pageTitle}

<div class="page page_issue_archive">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$pageTitle}
	<div class="mb-6">
		<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.archiveEyebrow"}</p>
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{$pageTitle|escape}</h1>
	</div>

	{if empty($issues)}
		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-6 sm:p-8 text-center">
			<div class="inline-flex items-center justify-center w-14 h-14 rounded-full bg-maroon-900/5 dark:bg-gold-500/10 text-maroon-900 dark:text-gold-300 mb-4">
				<i class="bx bx-archive text-2xl" aria-hidden="true"></i>
			</div>
			<p class="text-sm text-ink-600 dark:text-ivory-50/75">{translate key="current.noCurrentIssueDesc"}</p>
		</div>
	{else}
		<ul class="issues_archive grid gap-4 sm:gap-5 list-none p-0 m-0">
			{foreach from=$issues item="issue"}
				<li>
					{include file="frontend/objects/issue_summary.tpl"}
				</li>
			{/foreach}
		</ul>

		{if $prevPage > 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$prevPage}{/capture}
		{elseif $prevPage === 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}{/capture}
		{/if}
		{if $nextPage}
			{capture assign=nextUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$nextPage}{/capture}
		{/if}
		<div class="mt-8">
			{include file="frontend/components/pagination.tpl" prevUrl=$prevUrl nextUrl=$nextUrl showingStart=$showingStart showingEnd=$showingEnd total=$total}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
