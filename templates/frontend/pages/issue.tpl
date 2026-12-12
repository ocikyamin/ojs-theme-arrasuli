{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/issue.tpl
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$issueIdentification}

<div class="page page_issue">
	{if !$issue}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitleKey="current.noCurrentIssue"}
		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-6 sm:p-8">
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50 mb-3">{translate key="current.noCurrentIssue"}</h1>
			{include file="frontend/components/notification.tpl" type="warning" messageKey="current.noCurrentIssueDesc"}
		</div>
	{else}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitle=$issueIdentification}
		<div class="mb-6">
			<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.currentIssueEyebrow"}</p>
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{$issueIdentification|escape}</h1>
		</div>
		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-4 sm:p-6">
			{include file="frontend/objects/issue_toc.tpl"}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
