{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/contact.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="about.contact"}
<div class="page page_contact">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.contact"}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<div class="flex flex-wrap items-start justify-between gap-4 mb-6">
			<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="about.contact"}</h1>
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="contact" sectionTitleKey="about.contact"}
		</div>

		<div class="contact_section grid gap-6 md:grid-cols-2">
			{if $currentContext && $currentContext->getLocalizedData('publisherInstitution')}
				<div class="publisher p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
					<h2 class="font-display text-base font-bold text-maroon-900 dark:text-gold-300 mb-2">{translate key="plugins.themes.ayarrasuli.footer.publisher"}</h2>
					<div class="text-sm text-ink-600 dark:text-ivory-50/85">{$currentContext->getLocalizedData('publisherInstitution')|escape}</div>
				</div>
			{/if}
			{if $mailingAddress}
				<div class="address {if !($currentContext && $currentContext->getLocalizedData('publisherInstitution'))}md:col-span-2{/if} p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
					<h2 class="font-display text-base font-bold text-maroon-900 dark:text-gold-300 mb-2">{translate key="common.mailingAddress"}</h2>
					<div class="text-sm text-ink-600 dark:text-ivory-50/85">{$mailingAddress|nl2br|strip_unsafe_html}</div>
				</div>
			{/if}

			{if $contactTitle || $contactName || $contactAffiliation || $contactPhone || $contactEmail}
				<div class="contact primary p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
					<h2 class="font-display text-base font-bold text-maroon-900 dark:text-gold-300 mb-3">{translate key="about.contact.principalContact"}</h2>
					{if $contactName}<div class="name font-semibold text-ink-900 dark:text-ivory-50">{$contactName|escape}</div>{/if}
					{if $contactTitle}<div class="title text-sm text-ink-600 dark:text-ivory-50/75">{$contactTitle|escape}</div>{/if}
					{if $contactAffiliation}<div class="affiliation text-sm text-ink-600 dark:text-ivory-50/75 mt-1">{$contactAffiliation|strip_unsafe_html}</div>{/if}
					{if $contactPhone}<div class="phone mt-3 text-sm text-ink-700 dark:text-ivory-50/85"><span class="label font-medium">{translate key="about.contact.phone"}:</span> <span class="value">{$contactPhone|escape}</span></div>{/if}
					{if $contactEmail}<div class="email mt-1 text-sm">{mailto address=$contactEmail encode='javascript'}</div>{/if}
				</div>
			{/if}

			{if $supportName || $supportPhone || $supportEmail}
				<div class="contact support p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
					<h2 class="font-display text-base font-bold text-maroon-900 dark:text-gold-300 mb-3">{translate key="about.contact.supportContact"}</h2>
					{if $supportName}<div class="name font-semibold text-ink-900 dark:text-ivory-50">{$supportName|escape}</div>{/if}
					{if $supportPhone}<div class="phone mt-3 text-sm text-ink-700 dark:text-ivory-50/85"><span class="label font-medium">{translate key="about.contact.phone"}:</span> <span class="value">{$supportPhone|escape}</span></div>{/if}
					{if $supportEmail}<div class="email mt-1 text-sm">{mailto address=$supportEmail encode='javascript'}</div>{/if}
				</div>
			{/if}
		</div>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
