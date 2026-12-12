{**
 * plugins/themes/ayarrasuli/templates/frontend/components/editLink.tpl
 *}
{if in_array(PKP\security\Role::ROLE_ID_MANAGER, (array) $userRoles)}
	{if $sectionTitleKey}
		{capture assign='sectionTitle'}{translate key=$sectionTitleKey}{/capture}
	{/if}
	<a href="{url page=$page op=$op path=$path anchor=$anchor}" class="cmp_edit_link inline-flex items-center gap-2 min-h-[44px] px-3 py-2 rounded-md border border-maroon-900/15 dark:border-gold-500/25 text-sm font-semibold text-maroon-900 dark:text-gold-200 hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500">
		<i class="bx bx-edit-alt" aria-hidden="true"></i>
		<span>{translate key="common.edit"}</span>
		<span class="sr-only">{translate key="help.goToEditPage" sectionTitle=$sectionTitle}</span>
	</a>
{/if}
