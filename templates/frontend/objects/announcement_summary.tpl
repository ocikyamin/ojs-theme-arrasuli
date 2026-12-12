{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/announcement_summary.tpl
 *}
{if !$heading}{assign var="heading" value="h3"}{/if}
<article class="obj_announcement_summary bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl p-4 sm:p-5 shadow-card-royal">
	<div class="{if $announcement->image}sm:flex sm:gap-4{/if}">
		{if $announcement->image}
			<img class="obj_announcement_summary_image w-full sm:w-40 h-40 object-cover rounded-lg border border-border-subtle dark:border-gold-500/15 mb-4 sm:mb-0" src="{$announcement->imageUrl}" alt="{$announcement->imageAltText|escape}" loading="lazy" />
		{/if}
		<div class="obj_announcement_summary_details min-w-0 flex-1">
			<{$heading} class="font-display text-lg font-bold text-maroon-900 dark:text-ivory-50">
				<a class="hover:text-gold-600 dark:hover:text-gold-300 focus:outline-none focus:ring-2 focus:ring-gold-500 rounded-sm" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="announcement" op="view" path=$announcement->id}">
					{$announcement->getLocalizedData('title')|escape}
				</a>
			</{$heading}>
			<div class="date mt-1 text-xs sm:text-sm text-ink-600 dark:text-ivory-50/70 inline-flex items-center gap-1.5">
				<i class="bx bx-calendar" aria-hidden="true"></i>
				<span>{$announcement->datePosted|date_format:$dateFormatShort}</span>
			</div>
			<div class="summary mt-3 text-sm text-ink-600 dark:text-ivory-50/85 leading-relaxed">
				{$announcement->getLocalizedData('descriptionShort')|strip_unsafe_html}
				<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="announcement" op="view" path=$announcement->id}" class="inline-flex items-center gap-1 font-semibold text-maroon-800 dark:text-gold-300 hover:underline ml-1 min-h-[44px] sm:min-h-0">
					<span aria-hidden="true">{translate key="common.readMore"}</span>
					<span class="sr-only">{translate key="common.readMoreWithTitle" title=$announcement->getLocalizedData('title')|escape}</span>
				</a>
			</div>
		</div>
	</div>
</article>
