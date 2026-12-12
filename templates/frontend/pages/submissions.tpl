{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/submissions.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="about.submissions"}
<div class="page page_submissions">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.submissions"}
	<div class="mb-6">
		<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.submissionsEyebrow"}</p>
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.submissions"}</h1>
	</div>

	<div class="cmp_notification mb-6">
		{if $sections|@count == 0 || $currentContext->getData('disableSubmissions')}
			{translate key="author.submit.notAccepting"}
		{else}
			{if $isUserLoggedIn}
				{capture assign="newSubmission"}<a class="text-maroon-800 dark:text-gold-300 font-semibold underline" href="{url page="submission" op="wizard"}">{translate key="about.onlineSubmissions.newSubmission"}</a>{/capture}
				{capture assign="viewSubmissions"}<a class="text-maroon-800 dark:text-gold-300 font-semibold underline" href="{url page="submissions"}">{translate key="about.onlineSubmissions.viewSubmissions"}</a>{/capture}
				{translate key="about.onlineSubmissions.submissionActions" newSubmission=$newSubmission viewSubmissions=$viewSubmissions}
			{else}
				{capture assign="login"}<a class="text-maroon-800 dark:text-gold-300 font-semibold underline" href="{url page="login"}">{translate key="about.onlineSubmissions.login"}</a>{/capture}
				{capture assign="register"}<a class="text-maroon-800 dark:text-gold-300 font-semibold underline" href="{url page="user" op="register"}">{translate key="about.onlineSubmissions.register"}</a>{/capture}
				{translate key="about.onlineSubmissions.registrationRequired" login=$login register=$register}
			{/if}
		{/if}
	</div>

	<div class="space-y-6">
		{if $currentContext->getLocalizedData('authorGuidelines')}
		<section class="author_guidelines bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6" id="authorGuidelines">
			<div class="flex flex-wrap items-start justify-between gap-4 mb-4">
				<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.authorGuidelines"}</h2>
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}
			</div>
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">{$currentContext->getLocalizedData('authorGuidelines')}</div>
		</section>
		{/if}

		{if $submissionChecklist}
		<section class="submission_checklist bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6">
			<div class="flex flex-wrap items-start justify-between gap-4 mb-4">
				<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.submissionPreparationChecklist"}</h2>
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.submissionPreparationChecklist"}
			</div>
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">{$submissionChecklist}</div>
		</section>
		{/if}

		{if isset($submissionChecklistAfterContent)}
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">{$submissionChecklistAfterContent}</div>
		{/if}

		{if $currentContext->getLocalizedData('copyrightNotice')}
		<section class="copyright_notice bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6">
			<div class="flex flex-wrap items-start justify-between gap-4 mb-4">
				<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.copyrightNotice"}</h2>
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/authorGuidance" sectionTitleKey="about.copyrightNotice"}
			</div>
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">{$currentContext->getLocalizedData('copyrightNotice')}</div>
		</section>
		{/if}

		{if $currentContext->getLocalizedData('privacyStatement')}
		<section class="privacy_statement bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6" id="privacyStatement">
			<div class="flex flex-wrap items-start justify-between gap-4 mb-4">
				<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.privacyStatement"}</h2>
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="website" anchor="setup/privacy" sectionTitleKey="about.privacyStatement"}
			</div>
			<div class="pkp_prose text-ink-600 dark:text-ivory-50/85">{$currentContext->getLocalizedData('privacyStatement')}</div>
		</section>
		{/if}
	</div>
</div>
{include file="frontend/components/footer.tpl"}
