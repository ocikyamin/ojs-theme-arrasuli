{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/announcements.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="announcement.announcements"}

<div class="page page_announcements">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="announcement.announcements"}
	<div class="mb-6 flex flex-wrap items-start justify-between gap-4">
		<div>
			<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.announcementsEyebrow"}</p>
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="announcement.announcements"}</h1>
		</div>
		{include file="frontend/components/editLink.tpl" page="management" op="settings" path="announcements" anchor="announcements" sectionTitleKey="announcement.announcements"}
	</div>

	{if $announcementsIntroduction}
		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 mb-6">
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">
				{$announcementsIntroduction|strip_unsafe_html}
			</div>
		</div>
	{/if}

	{include file="frontend/components/announcements.tpl"}
</div>

{include file="frontend/components/footer.tpl"}
