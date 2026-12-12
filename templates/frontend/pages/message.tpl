{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/message.tpl
 *}
{include file="frontend/components/header.tpl"}

<div class="page page_message">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey=$pageTitle}
	<div class="max-w-2xl bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-6 sm:p-8">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key=$pageTitle}</h1>
		<div class="description mt-4 text-ink-600 dark:text-ivory-50/85">
			{if $messageTranslated}{ $messageTranslated}{else}{translate key=$message}{/if}
		</div>
		{if $backLink}
			<div class="cmp_back_link mt-6">
				<a class="inline-flex items-center gap-2 min-h-[44px] px-4 py-2 rounded-md border border-maroon-900/15 dark:border-gold-500/25 text-maroon-900 dark:text-gold-200 font-semibold hover:bg-ivory-50 dark:hover:bg-maroon-800" href="{$backLink}">
					<i class="bx bx-left-arrow-alt" aria-hidden="true"></i>
					<span>{translate key=$backLinkLabel}</span>
				</a>
			</div>
		{/if}
	</div>
</div>

{include file="frontend/components/footer.tpl"}
