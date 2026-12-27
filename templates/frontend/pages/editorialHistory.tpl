{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/editorialHistory.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="common.editorialHistory"}
<div class="page page_masthead">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="common.editorialHistory"}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50 mb-2">{translate key="common.editorialHistory.page"}</h1>
		<p class="text-ink-600 dark:text-ivory-50/75 mb-6">{translate key="common.editorialHistory.page.description"}</p>
		{foreach from=$mastheadRoles item="mastheadRole"}
			{if array_key_exists($mastheadRole->id, $mastheadUsers)}
				<section class="mb-8 last:mb-0">
					<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-gold-300 mb-3 pb-2 border-b border-border-subtle dark:border-gold-500/15">{$mastheadRole->getLocalizedData('name')|escape}</h2>
					<ul class="user_listing space-y-3" role="list">
						{foreach from=$mastheadUsers[$mastheadRole->id] item="mastheadUser"}
							<li class="p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
								{strip}
								<div class="date_start text-xs text-ink-500 dark:text-ivory-50/60 mb-1">
									{foreach name="services" from=$mastheadUser['services'] item="service"}
										{translate key="common.fromUntil" from=$service['dateStart'] until=$service['dateEnd']}
										{if !$smarty.foreach.services.last}{translate key="common.commaListSeparator"}{/if}
									{/foreach}
								</div>
								<div class="name font-semibold text-ink-900 dark:text-ivory-50">
									{$mastheadUser['user']->getFullName()|escape}
									{if $mastheadUser['user']->getData('orcid')}
										<span class="orcid ml-1 align-middle">
											<a href="{$mastheadUser['user']->getData('orcid')|escape}" target="_blank" rel="noopener noreferrer" aria-label="{translate key="common.editorialHistory.page.orcidLink" name=$mastheadUser['user']->getFullName()|escape}">
												{if $mastheadUser['user']->hasVerifiedOrcid()}{$orcidIcon}{else}<span class="text-xs font-semibold text-maroon-800 dark:text-gold-300 underline">ORCID</span>{/if}
											</a>
										</span>
									{/if}
								</div>
								{if !empty($mastheadUser['user']->getLocalizedData('affiliation'))}
									<div class="affiliation text-sm text-ink-600 dark:text-ivory-50/75 mt-1">{$mastheadUser['user']->getLocalizedData('affiliation')|escape}</div>
								{/if}
								{if $mastheadUser['user']->getCountryLocalized()}
									<div class="country text-sm text-ink-600 dark:text-ivory-50/75">{$mastheadUser['user']->getCountryLocalized()|escape}</div>
								{/if}
								{/strip}
							</li>
						{/foreach}
					</ul>
				</section>
			{/if}
		{/foreach}
		{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="masthead" sectionTitleKey="common.editorialHistory"}
		<div class="pkp_prose mt-6 text-ink-600 dark:text-ivory-50/85">{$currentContext->getLocalizedData('editorialHistory')}</div>
	</div>
</div>
{include file="frontend/components/footer.tpl"}
