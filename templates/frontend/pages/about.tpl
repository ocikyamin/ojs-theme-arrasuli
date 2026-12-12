{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/about.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="about.aboutContext"}
<div class="page page_about">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.aboutContext"}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<div class="flex flex-wrap items-start justify-between gap-4 mb-6">
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.aboutContext"}</h1>
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="masthead" sectionTitleKey="about.aboutContext"}
		</div>
		<div class="pkp_prose text-ink-600 dark:text-ivory-50/85 leading-relaxed">
			{$currentContext->getLocalizedData('about')}
		</div>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
