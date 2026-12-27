{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/userRegister.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="user.register"}
{assign var="siteContextId" value=PKP\core\PKPApplication::SITE_CONTEXT_ID|intval}
<div class="page page_register">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.register"}
	<div class="max-w-3xl">
		<div class="mb-6">
			<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.accountEyebrow"}</p>
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="user.register"}</h1>
			<p class="mt-2 text-sm text-ink-600 dark:text-ivory-50/75">{translate key="common.requiredField"}</p>
		</div>

		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6">
			<form class="cmp_form register space-y-6" id="register" method="post" action="{url op="register"}" role="form">
				{if $orcidEnabled}
					{include file="form/orcidProfile.tpl"}
				{/if}
				{csrf}
				{if $source}
					<input type="hidden" name="source" value="{$source|escape}" />
				{/if}
				{include file="common/formErrors.tpl"}
				{include file="frontend/components/registrationForm.tpl"}

				{if $currentContext}
					<fieldset class="consent">
						{if $currentContext->getData('privacyStatement')}
							<legend class="pkp_screen_reader">{translate key="user.register.form.privacyConsentLabel"}</legend>
							<div class="fields">
								<div class="optin optin-privacy">
									<label class="inline-flex items-start gap-3 text-sm text-ink-700 dark:text-ivory-50/85">
										<input type="checkbox" name="privacyConsent" value="1"{if $privacyConsent} checked="checked"{/if} class="mt-1 h-4 w-4 rounded border-border-subtle text-maroon-900 focus:ring-gold-500">
										<span>
										{capture assign="privacyUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}{/capture}
										{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}
										</span>
									</label>
								</div>
							</div>
						{/if}
						<div class="fields mt-3">
							<div class="optin optin-email">
								<label class="inline-flex items-start gap-3 text-sm text-ink-700 dark:text-ivory-50/85">
									<input type="checkbox" name="emailConsent" value="1"{if $emailConsent} checked="checked"{/if} class="mt-1 h-4 w-4 rounded border-border-subtle text-maroon-900 focus:ring-gold-500">
									<span>{translate key="user.register.form.emailConsent"}</span>
								</label>
							</div>
						</div>
					</fieldset>

					{assign var=contextId value=$currentContext->getId()}
					{assign var=userCanRegisterReviewer value=0}
					{foreach from=$reviewerUserGroups[$contextId] item=userGroup}
						{if $userGroup->permitSelfRegistration}
							{assign var=userCanRegisterReviewer value=$userCanRegisterReviewer+1}
						{/if}
					{/foreach}
					{if $userCanRegisterReviewer}
						<fieldset class="reviewer">
							{if $userCanRegisterReviewer > 1}
								<legend class="block font-display text-lg font-bold text-maroon-900 dark:text-gold-300 mb-2">{translate key="user.reviewerPrompt"}</legend>
								{capture assign="checkboxLocaleKey"}user.reviewerPrompt.userGroup{/capture}
							{else}
								{capture assign="checkboxLocaleKey"}user.reviewerPrompt.optin{/capture}
							{/if}
							<div class="fields space-y-3">
								<div id="reviewerOptinGroup" class="optin space-y-2">
									{foreach from=$reviewerUserGroups[$contextId] item=userGroup}
										{if $userGroup->permitSelfRegistration}
											<label class="inline-flex items-start gap-3 text-sm text-ink-700 dark:text-ivory-50/85">
												{assign var="userGroupId" value=$userGroup->id}
												<input type="checkbox" name="reviewerGroup[{$userGroupId}]" value="1"{if in_array($userGroupId, $userGroupIds)} checked="checked"{/if} class="mt-1 h-4 w-4 rounded border-border-subtle text-maroon-900 focus:ring-gold-500">
												<span>{translate key=$checkboxLocaleKey userGroup=$userGroup->getLocalizedData('name')}</span>
											</label>
										{/if}
									{/foreach}
								</div>
								<div id="reviewerInterests" class="reviewer_interests">
									<label class="block">
										<span class="label block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">{translate key="user.interests"}</span>
										<input type="text" name="interests" id="interests" value="{$interests|default:""|escape}" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
									</label>
								</div>
							</div>
						</fieldset>
					{/if}
				{/if}

				{include file="frontend/components/registrationFormContexts.tpl"}

				{if !$currentContext}
					<div class="fields">
						<div class="reviewer_nocontext_interests">
							<label class="block">
								<span class="label block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">{translate key="user.register.noContextReviewerInterests"}</span>
								<input type="text" name="interests" id="interests" value="{$interests|default:""|escape}" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
							</label>
						</div>
					</div>
					{if $siteWidePrivacyStatement}
						<div class="fields">
							<div class="optin optin-privacy">
								<label class="inline-flex items-start gap-3 text-sm text-ink-700 dark:text-ivory-50/85">
									<input type="checkbox" name="privacyConsent[{$siteContextId}]" id="privacyConsent[{$siteContextId}]" value="1"{if $privacyConsent[$siteContextId]} checked="checked"{/if} class="mt-1 h-4 w-4 rounded border-border-subtle text-maroon-900 focus:ring-gold-500">
									<span>{capture assign="privacyUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}{/capture}{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}</span>
								</label>
							</div>
						</div>
					{/if}
					<div class="fields">
						<div class="optin optin-email">
							<label class="inline-flex items-start gap-3 text-sm text-ink-700 dark:text-ivory-50/85">
								<input type="checkbox" name="emailConsent" value="1"{if $emailConsent} checked="checked"{/if} class="mt-1 h-4 w-4 rounded border-border-subtle text-maroon-900 focus:ring-gold-500">
								<span>{translate key="user.register.form.emailConsent"}</span>
							</label>
						</div>
					</div>
				{/if}

				{if $recaptchaPublicKey}
					<fieldset class="recaptcha_wrapper">
						<div class="fields">
							<div class="recaptcha">
								<div class="g-recaptcha" data-sitekey="{$recaptchaPublicKey|escape}"></div><label for="g-recaptcha-response" hidden>{translate key="plugins.themes.ayarrasuli.a11y.recaptchaResponse"}</label>
							</div>
						</div>
					</fieldset>
				{/if}
				{if $altchaEnabled}
					<fieldset class="altcha_wrapper">
						<div class="fields">
							<altcha-widget challengejson='{$altchaChallenge|@json_encode}' floating></altcha-widget>
						</div>
					</fieldset>
				{/if}

				<div class="buttons flex flex-col sm:flex-row sm:items-center gap-3 pt-2">
					<button class="submit btn-glossy-gold inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md font-semibold focus:outline-none focus:ring-2 focus:ring-gold-300" type="submit">
						{translate key="user.register"}
					</button>
					{capture assign="rolesProfileUrl"}{url page="user" op="profile" path="roles"}{/capture}
					<a href="{url page="login" source=$rolesProfileUrl}" class="login inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md border border-maroon-900/15 dark:border-gold-500/25 text-maroon-900 dark:text-gold-200 font-semibold hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500">{translate key="user.login"}</a>
				</div>
			</form>
		</div>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
