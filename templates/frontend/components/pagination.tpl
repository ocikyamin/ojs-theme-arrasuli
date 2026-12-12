{**
 * plugins/themes/ayarrasuli/templates/frontend/components/pagination.tpl
 *}
{if $prevUrl || $nextUrl}
	<nav class="cmp_pagination flex flex-col sm:flex-row items-center justify-between gap-3 mt-8" aria-label="{translate|escape key="common.pagination.label"}">
		<div>
			{if $prevUrl}
				<a class="prev inline-flex items-center gap-2 min-h-[44px] px-4 py-2 rounded-md border border-border-subtle dark:border-gold-500/20 bg-surface-white dark:bg-maroon-900/30 text-sm font-semibold text-maroon-900 dark:text-gold-200 hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500" href="{$prevUrl}">
					<i class="bx bx-left-arrow-alt" aria-hidden="true"></i>
					<span>{translate key="help.previous"}</span>
				</a>
			{/if}
		</div>
		<span class="current text-sm text-ink-600 dark:text-ivory-50/75">
			{translate key="common.pagination" start=$showingStart end=$showingEnd total=$total}
		</span>
		<div>
			{if $nextUrl}
				<a class="next inline-flex items-center gap-2 min-h-[44px] px-4 py-2 rounded-md border border-border-subtle dark:border-gold-500/20 bg-surface-white dark:bg-maroon-900/30 text-sm font-semibold text-maroon-900 dark:text-gold-200 hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500" href="{$nextUrl}">
					<span>{translate key="help.next"}</span>
					<i class="bx bx-right-arrow-alt" aria-hidden="true"></i>
				</a>
			{/if}
		</div>
	</nav>
{/if}
