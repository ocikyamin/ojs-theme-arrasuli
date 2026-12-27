{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/issue_summary.tpl
 *}
{assign var=issueTitle value=$issue->getLocalizedTitle()}
{assign var=issueSeries value=$issue->getIssueSeries()}
{assign var=issueCover value=$issue->getLocalizedCoverImageUrl()}

<div class="obj_issue_summary bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-4 sm:p-5 flex gap-4 sm:gap-5">
	{if $issueCover}
		<a class="cover shrink-0 w-20 sm:w-28" href="{url op="view" path=$issue->getBestIssueId()}">
			<img class="w-full h-auto rounded-lg border border-border-subtle dark:border-gold-500/15" src="{$issueCover|escape}" alt="{$issue->getLocalizedCoverImageAltText()|escape|default:''}" loading="lazy">
		</a>
	{/if}
	<div class="min-w-0 flex-1">
		<a class="title block font-display text-lg font-bold text-maroon-900 dark:text-ivory-50 hover:text-gold-600 dark:hover:text-gold-300 focus:outline-none focus:ring-2 focus:ring-gold-500 rounded-sm" href="{url op="view" path=$issue->getBestIssueId()}">
			{if $issueTitle}{$issueTitle|escape}{else}{$issueSeries|escape}{/if}
		</a>
		{if $issueTitle && $issueSeries}
			<div class="series mt-1 text-sm text-ink-600 dark:text-ivory-50/75">{$issueSeries|escape}</div>
		{/if}
		<div class="mt-2 flex flex-wrap gap-x-3 gap-y-1 text-xs sm:text-sm text-ink-600 dark:text-ivory-50/70">
			{if $issue->getDatePublished()}
				<span class="inline-flex items-center gap-1.5">
					<i class="bx bx-calendar" aria-hidden="true"></i>
					<span>{$issue->getDatePublished()|date_format:$dateFormatShort}</span>
				</span>
			{/if}
			{if $currentJournal}
				{assign var=ayIssnPlaceholder value=$activeTheme->getOption('issnPlaceholder')}
				{if !$ayIssnPlaceholder}{assign var=ayIssnPlaceholder value="xxxx-xxxx"}{/if}
				<span class="inline-flex items-center gap-1.5">
					<i class="bx bx-barcode" aria-hidden="true"></i>
					<span>{if $currentJournal->getData('onlineIssn')}E-ISSN {$currentJournal->getData('onlineIssn')|escape}{elseif $currentJournal->getData('printIssn')}P-ISSN {$currentJournal->getData('printIssn')|escape}{else}E-ISSN {$ayIssnPlaceholder|escape}{/if}</span>
				</span>
			{/if}
		</div>
		<div class="description mt-3 text-sm text-ink-600 dark:text-ivory-50/80 line-clamp-3">
			{$issueDescription|strip_unsafe_html|nl2br}
		</div>
	</div>
</div>
