{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/privacy.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="manager.setup.privacyStatement"}
<div class="page page_privacy">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="manager.setup.privacyStatement"}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50 mb-6">{translate key="manager.setup.privacyStatement"}</h1>
		<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">{$privacyStatement}</div>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
