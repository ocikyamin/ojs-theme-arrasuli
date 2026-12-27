{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/userLogin.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="user.login"}

<div class="page page_login">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.login"}
	<div class="max-w-xl">
		<div class="mb-6">
			<p class="text-xs font-semibold tracking-[0.16em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="plugins.themes.ayarrasuli.section.accountEyebrow"}</p>
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="user.login"}</h1>
			<p class="mt-2 text-sm text-ink-600 dark:text-ivory-50/75">{translate key="common.requiredField"}</p>
		</div>

		{if $loginMessage}
			{include file="frontend/components/notification.tpl" type="warning" messageKey=$loginMessage}
		{/if}

		<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6">
			<form class="cmp_form cmp_form login space-y-5" id="login" method="post" action="{$loginUrl}" role="form">
				{csrf}
				{if $error}
					<div class="pkp_form_error">{translate key=$error reason=$reason}</div>
				{/if}
				<input type="hidden" name="source" value="{$source|default:""|escape}" />

				<fieldset class="fields space-y-4">
					<legend class="pkp_screen_reader">{translate key="user.login"}</legend>
					<div class="username">
						<label class="block">
							<span class="label block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">
								{translate key="user.usernameOrEmail"}
								<span class="required text-maroon-700" aria-hidden="true">*</span>
								<span class="pkp_screen_reader">{translate key="common.required"}</span>
							</span>
							<input type="text" name="username" id="username" value="{$username|default:""|escape}" required aria-required="true" autocomplete="username" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
						</label>
					</div>
					<div class="password">
						<label class="block">
							<span class="label block text-sm font-medium text-ink-700 dark:text-ivory-50/85 mb-2">
								{translate key="user.password"}
								<span class="required text-maroon-700" aria-hidden="true">*</span>
								<span class="pkp_screen_reader">{translate key="common.required"}</span>
							</span>
							<input type="password" name="password" id="password" value="{$password|default:""|escape}" password="true" maxlength="32" required aria-required="true" autocomplete="current-password" class="w-full min-h-[44px] rounded-lg border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950/40 px-4 py-2.5 text-ink-900 dark:text-ivory-50 focus:outline-none focus:ring-2 focus:ring-gold-500">
						</label>
						<a class="inline-flex items-center mt-2 text-sm text-maroon-800 dark:text-gold-300 hover:underline min-h-[44px] sm:min-h-0" href="{url page="login" op="lostPassword"}">
							{translate key="user.login.forgotPassword"}
						</a>
					</div>
					<div class="remember checkbox">
						<label class="inline-flex items-start gap-3 text-sm text-ink-700 dark:text-ivory-50/85">
							<input type="checkbox" name="remember" id="remember" value="1" checked="$remember" class="mt-1 h-4 w-4 rounded border-border-subtle text-maroon-900 focus:ring-gold-500">
							<span class="label">{translate key="user.login.rememberUsernameAndPassword"}</span>
						</label>
					</div>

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
							{translate key="user.login"}
						</button>
						{if !$disableUserReg}
							{capture assign=registerUrl}{url page="user" op="register" source=$source}{/capture}
							<a href="{$registerUrl}" class="register inline-flex items-center justify-center min-h-[44px] px-5 py-2.5 rounded-md border border-maroon-900/15 dark:border-gold-500/25 text-maroon-900 dark:text-gold-200 font-semibold hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500">
								{translate key="user.login.registerNewAccount"}
							</a>
						{/if}
					</div>
				</fieldset>
			</form>
		</div>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
