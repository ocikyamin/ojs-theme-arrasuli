{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/orcidVerify.tpl
 *}
{include file="frontend/components/header.tpl"}
<div class="page page_message">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="orcid.verify.title"}
	<div class="max-w-2xl bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50 mb-4">{translate key="orcid.verify.title"}</h1>
		<div class="description pkp_prose text-ink-600 dark:text-ivory-50/85">
			{if $verifySuccess}
				<p>{translate key="orcid.verify.success"}</p>
			{else}
				<p>{translate key="orcid.verify.failure"}</p>
				{if $authFailure}
					<p class="orcid-error">{translate key="orcid.authFailure"}</p>
				{elseif $duplicateOrcid}
					<p class="orcid-error">{translate key="orcid.verify.duplicateOrcid"}</p>
				{elseif $denied}
					<p class="orcid-error">{translate key="orcid.authDenied"}</p>
				{elseif $failure}
					<p class="orcid-error">{translate key="orcid.failure.contact"}</p>
				{/if}
			{/if}
		</div>
		{if $verifySuccess}
			<div class="mt-6">
				{if $sendSubmission}
					<a class="btn-glossy-gold inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md font-semibold" href="{url page="orcidVerify" op="sendSubmission"}">{translate key="orcid.verify.sendSubmissionToOrcid"}</a>
				{elseif $sendReview}
					<a class="btn-glossy-gold inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md font-semibold" href="{url page="orcidVerify" op="sendReview" id=$reviewAssignmentId}">{translate key="orcid.verify.sendReviewToOrcid"}</a>
				{elseif $hasValidatedOrcid}
					<a class="inline-flex items-center min-h-[44px] text-maroon-800 dark:text-gold-300 font-semibold hover:underline" href="{$orcid|escape}">{$orcidIcon}{$orcid|escape}</a>
				{/if}
			</div>
		{/if}
	</div>
</div>
{include file="frontend/components/footer.tpl"}
