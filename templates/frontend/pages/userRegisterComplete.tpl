{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/userRegisterComplete.tpl
 *}
{include file="frontend/components/header.tpl"}
<div class="page page_register_complete">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey=$pageTitle}
	<div class="max-w-2xl bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-6 sm:p-8">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key=$pageTitle}</h1>
		<p class="mt-3 text-ink-600 dark:text-ivory-50/85">{translate key="user.login.registrationComplete.instructions"}</p>
		<ul class="registration_complete_actions mt-6 grid gap-3 sm:grid-cols-2">
			{if array_intersect(array(PKP\security\Role::ROLE_ID_MANAGER, PKP\security\Role::ROLE_ID_SUB_EDITOR, PKP\security\Role::ROLE_ID_ASSISTANT, PKP\security\Role::ROLE_ID_REVIEWER), (array)$userRoles)}
				<li class="view_submissions">
					<a class="flex items-center gap-3 min-h-[44px] p-4 rounded-lg border border-border-subtle dark:border-gold-500/15 hover:border-gold-500/50 hover:bg-ivory-50 dark:hover:bg-maroon-800/50 text-maroon-900 dark:text-ivory-50 font-medium" href="{url page="submissions"}">
						<i class="bx bx-folder-open text-xl text-gold-600" aria-hidden="true"></i><span>{translate key="user.login.registrationComplete.manageSubmissions"}</span>
					</a>
				</li>
			{/if}
			{if $currentContext}
				<li class="new_submission">
					<a class="flex items-center gap-3 min-h-[44px] p-4 rounded-lg border border-border-subtle dark:border-gold-500/15 hover:border-gold-500/50 hover:bg-ivory-50 dark:hover:bg-maroon-800/50 text-maroon-900 dark:text-ivory-50 font-medium" href="{url page="submission" op="wizard"}">
						<i class="bx bx-plus-circle text-xl text-gold-600" aria-hidden="true"></i><span>{translate key="user.login.registrationComplete.newSubmission"}</span>
					</a>
				</li>
			{/if}
			<li class="edit_profile">
				<a class="flex items-center gap-3 min-h-[44px] p-4 rounded-lg border border-border-subtle dark:border-gold-500/15 hover:border-gold-500/50 hover:bg-ivory-50 dark:hover:bg-maroon-800/50 text-maroon-900 dark:text-ivory-50 font-medium" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="profile"}">
					<i class="bx bx-user text-xl text-gold-600" aria-hidden="true"></i><span>{translate key="user.editMyProfile"}</span>
				</a>
			</li>
			<li class="browse">
				<a class="flex items-center gap-3 min-h-[44px] p-4 rounded-lg border border-border-subtle dark:border-gold-500/15 hover:border-gold-500/50 hover:bg-ivory-50 dark:hover:bg-maroon-800/50 text-maroon-900 dark:text-ivory-50 font-medium" href="{url page="index"}">
					<i class="bx bx-home-alt-2 text-xl text-gold-600" aria-hidden="true"></i><span>{translate key="user.login.registrationComplete.continueBrowsing"}</span>
				</a>
			</li>
		</ul>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
