{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/information.tpl
 *}
{if !$contentOnly}
	{include file="frontend/components/header.tpl" pageTitle=$pageTitle}
{/if}
<div class="page page_information">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey=$pageTitle}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<div class="flex flex-wrap items-start justify-between gap-4 mb-6">
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key=$pageTitle}</h1>
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="website" anchor="setup/information" sectionTitleKey="manager.website.information"}
		</div>
		<div class="description pkp_prose text-ink-600 dark:text-ivory-50/85">{$content}</div>
	</div>
</div>
{if !$contentOnly}
	{include file="frontend/components/footer.tpl"}
{/if}
