{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/announcement_full.tpl
 *}
<article class="obj_announcement_full">
	<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{$announcement->getLocalizedData('title')|escape}</h1>
	<div class="date mt-2 text-sm text-ink-600 dark:text-ivory-50/70 inline-flex items-center gap-1.5">
		<i class="bx bx-calendar" aria-hidden="true"></i>
		<span>{$announcement->datePosted->format($dateFormatShort)}</span>
	</div>
	{if $announcement->image}
		<img class="obj_announcement_full_image mt-5 w-full max-h-[420px] object-cover rounded-xl border border-border-subtle dark:border-gold-500/15" src="{$announcement->imageUrl}" alt="{$announcement->imageAltText|escape}" />
	{/if}
	<div class="description mt-6 pkp_prose text-ink-600 dark:text-ivory-50/85 leading-relaxed">
		{if $announcement->getLocalizedData('description')}
			{$announcement->getLocalizedData('description')|strip_unsafe_html}
		{else}
			{$announcement->getLocalizedData('descriptionShort')|strip_unsafe_html}
		{/if}
	</div>
</article>
