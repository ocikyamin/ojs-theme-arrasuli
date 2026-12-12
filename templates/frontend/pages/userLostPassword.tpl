{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/userLostPassword.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="user.login.resetPassword"}

<div class="page page_lost_password">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.login.resetPassword"}
	<div class="max-w-xl">
		<div class="mb-6">
			<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.accountEyebrow"}</p>
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="user.login.resetPassword"}</h1>
			<p class="mt-2 text-sm text-ink-600 dark:text-ivory-50/75">{translate key="user.login.resetPasswordInstructions"}</p>
		</div>

		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6">
			<form class="cmp_form lost_password space-y-5" id="lostPasswordForm" action="{url page="login" op="requestResetPassword"}" method="post" role="form">
				{csrf}
				{if $error}
					<div class="pkp_form_error">{translate key=$error reason=$reason}</div>
				{/if}
				<div class="fields space-y-4">
					<div class="email">
						<label class="block">
							<span class="label block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">
								{translate key="user.login.registeredEmail"}
								<span class="required text-maroon-700" aria-hidden="true">*</span>
								<span class="pkp_screen_reader">{translate key="common.required"}</span>
							</span>
							<input type="email" name="email" id="email" value="{$email|escape}" required aria-required="true" autocomplete="email" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
						</label>
					</div>

					{if $altchaEnabled}
						<fieldset class="altcha_wrapper">
							<div class="fields">
								<altcha-widget challengejson='{$altchaChallenge|@json_encode}' floating></altcha-widget>
							</div>
						</fieldset>
					{/if}

					<div class="buttons flex flex-col sm:flex-row sm:items-center gap-3 pt-2">
						<button class="submit btn-glossy-gold inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md font-semibold focus:outline-none focus:ring-2 focus:ring-gold-300" type="submit">
							{translate key="user.login.resetPassword"}
						</button>
						{if !$disableUserReg}
							{capture assign=registerUrl}{url page="user" op="register" source=$source}{/capture}
							<a href="{$registerUrl}" class="register inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md border border-maroon-900/15 dark:border-gold-500/25 text-maroon-900 dark:text-gold-200 font-semibold hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500">
								{translate key="user.login.registerNewAccount"}
							</a>
						{/if}
					</div>
				</div>
			</form>
		</div>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
