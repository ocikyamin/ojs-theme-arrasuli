{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/indexJournal.tpl
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal">
	{if $highlights && $highlights->count()}
		<section class="mb-8 sm:mb-10">
			{include file="frontend/components/highlights.tpl" highlights=$highlights}
		</section>
	{/if}

	{if $activeTheme && !$activeTheme->getOption('useHomepageImageAsHeader') && $homepageImage}
		<div class="homepage_image mb-8 rounded-xl overflow-hidden border border-border-subtle bg-surface-white shadow-card-royal">
			<img class="w-full h-auto" src="{$publicFilesDir}/{$homepageImage.uploadName|escape:"url"}"{if $homepageImage.altText} alt="{$homepageImage.altText|escape}"{/if}>
		</div>
	{/if}

	{assign var=showJournalDesc value=false}
	{if $activeTheme && $activeTheme->getOption('showDescriptionInJournalIndex')}
		{assign var=showJournalDesc value=true}
	{/if}
	{if $showJournalDesc}
		<section class="homepage_about bg-surface-white dark:bg-maroon-900/30 border border-border-subtle dark:border-gold-500/15 rounded-xl p-5 sm:p-6 shadow-card-royal mb-8" id="homepageAbout">
			<div class="flex items-center gap-3 mb-4">
				<span class="inline-flex items-center justify-center w-10 h-10 rounded-lg bg-maroon-900 text-gold-300"><i class="bx bx-info-circle text-xl" aria-hidden="true"></i></span>
				<h2 class="font-display text-xl sm:text-2xl font-bold text-maroon-900 dark:text-gold-300">{translate key="about.aboutContext"}</h2>
			</div>
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">
				{$currentContext->getLocalizedData('description')}
			</div>
		</section>
	{/if}

	{assign var=ayShowAnnouncements value=$activeTheme->getOption('showAnnouncements')}
	{if $ayShowAnnouncements}
		{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}
	{/if}

	{if $issue}
		<section class="current_issue mb-8 sm:mb-10" id="homepageIssue">
			<div class="flex items-end justify-between gap-4 mb-5">
				<div>
					<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.currentIssueEyebrow"}</p>
					<h2 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="journal.currentIssue"}</h2>
					<p class="mt-1 text-sm text-ink-600 dark:text-ivory-50/75">{$issue->getIssueIdentification()|escape}</p>
				</div>
				<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="hidden sm:inline-flex items-center gap-2 text-sm font-semibold text-maroon-800 dark:text-gold-300 hover:text-gold-600 dark:hover:text-gold-200 min-h-[44px]">
					<span>{translate key="journal.viewAllIssues"}</span>
					<i class="bx bx-right-arrow-alt" aria-hidden="true"></i>
				</a>
			</div>

			<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-4 sm:p-6">
				{include file="frontend/objects/issue_toc.tpl" heading="h3"}
			</div>

			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="sm:hidden mt-4 inline-flex items-center gap-2 text-sm font-semibold text-maroon-800 dark:text-gold-300 min-h-[44px]">
				<span>{translate key="journal.viewAllIssues"}</span>
				<i class="bx bx-right-arrow-alt" aria-hidden="true"></i>
			</a>
		</section>
	{else}
		<section class="current_issue mb-8 sm:mb-10" id="homepageIssue">
			<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-6 sm:p-8 text-center">
				<div class="inline-flex items-center justify-center w-14 h-14 rounded-full bg-maroon-900/5 dark:bg-gold-500/10 text-maroon-900 dark:text-gold-300 mb-4">
					<i class="bx bx-book-content text-2xl" aria-hidden="true"></i>
				</div>
				<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-ivory-50 mb-2">{translate key="journal.currentIssue"}</h2>
				<p class="text-sm text-ink-600 dark:text-ivory-50/75">{translate key="plugins.themes.ayarrasuli.empty.issue"}</p>
			</div>
		</section>
	{/if}

	{if $additionalHomeContent}
		<section class="additional_content bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6">
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">
				{$additionalHomeContent}
			</div>
		</section>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
