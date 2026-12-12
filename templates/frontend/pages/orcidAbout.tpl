{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/orcidAbout.tpl
 *}
{include file="frontend/components/header.tpl"}
<div class="page page_message">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="orcid.about.title"}
	<div class="max-w-3xl bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8 space-y-5">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50">{translate key="orcid.about.title"}</h1>
		<div class="description pkp_prose text-ink-600 dark:text-ivory-50/85">{translate key="orcid.about.orcidExplanation"}</div>
		<div>
			<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-gold-300 mb-2">{translate key="orcid.about.howAndWhy.title"}</h2>
			<div class="description pkp_prose text-ink-600 dark:text-ivory-50/85">
				{if $isMemberApi}{translate key="orcid.about.howAndWhyMemberAPI"}{else}{translate key="orcid.about.howAndWhyPublicAPI"}{/if}
			</div>
		</div>
		<div>
			<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-gold-300 mb-2">{translate key="orcid.about.display.title"}</h2>
			<div class="description pkp_prose text-ink-600 dark:text-ivory-50/85">{translate key="orcid.about.display"}</div>
		</div>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
