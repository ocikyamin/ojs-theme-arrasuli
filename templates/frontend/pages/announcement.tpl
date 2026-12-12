{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/announcement.tpl
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$announcement->getLocalizedData('title')|escape}

<div class="page page_announcement">
	{include file="frontend/components/breadcrumbs_announcement.tpl" currentTitle=$announcement->getLocalizedData('title')|escape}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		{include file="frontend/objects/announcement_full.tpl"}
	</div>
</div>

{include file="frontend/components/footer.tpl"}
