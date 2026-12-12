{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/announcements_list.tpl
 *}
{if $numAnnouncements && $announcements|@count}
	<section class="cmp_announcements mb-8 sm:mb-10" id="homepageAnnouncements">
		<div class="flex items-center justify-between gap-4 mb-5">
			<div>
				<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.announcementsEyebrow"}</p>
				<h2 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="announcement.announcements"}</h2>
			</div>
			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="announcement"}" class="hidden sm:inline-flex items-center gap-2 text-sm font-semibold text-maroon-800 dark:text-gold-300 min-h-[44px]">
				<span>{translate key="common.more"}</span>
				<i class="bx bx-right-arrow-alt" aria-hidden="true"></i>
			</a>
		</div>
		<div class="space-y-4">
			{foreach name=announcements from=$announcements item=announcement}
				{if $smarty.foreach.announcements.iteration > $numAnnouncements}{break}{/if}
				{include file="frontend/objects/announcement_summary.tpl" heading="h3"}
			{/foreach}
		</div>
	</section>
{/if}
