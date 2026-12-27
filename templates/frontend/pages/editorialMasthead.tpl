{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/editorialMasthead.tpl
 *}
{include file="frontend/components/header.tpl" pageTitle="common.editorialMasthead"}
<div class="page page_masthead">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="common.editorialMasthead"}
	<div class="bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-xl shadow-card-royal p-5 sm:p-6 lg:p-8">
		<h1 class="font-display text-2xl sm:text-3xl font-bold text-maroon-900 dark:text-ivory-50 mb-6">{translate key="common.editorialMasthead"}</h1>
		{foreach from=$mastheadRoles item="mastheadRole"}
			{if array_key_exists($mastheadRole->id, $mastheadUsers)}
				<section class="mb-8 last:mb-0">
					<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-gold-300 mb-3 pb-2 border-b border-border-subtle dark:border-gold-500/15">{$mastheadRole->getLocalizedData('name')|escape}</h2>
					<ul class="user_listing space-y-3" role="list">
					{foreach from=$mastheadUsers[$mastheadRole->id] item="mastheadUser"}
						<li class="p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
							{strip}
								{if !empty($mastheadUser['dateStart'])}
									<div class="date_start text-xs text-ink-500 dark:text-ivory-50/60 mb-1">{translate key="common.fromUntil" from=$mastheadUser['dateStart'] until=""}</div>
								{/if}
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
								{if $mastheadUser['user']->getLocalizedData('biography')}
									<div class="biography text-sm text-ink-600 dark:text-ivory-50/75 mt-2">{$mastheadUser['user']->getLocalizedData('biography')|strip_unsafe_html|truncate:220:"…"}</div>
								{/if}
							{/strip}
						</li>
					{/foreach}
					</ul>
				</section>
			{/if}
		{/foreach}
		<p class="mt-6 text-sm text-ink-600 dark:text-ivory-50/75">
			{capture assign=editorialHistoryUrl}{url page="about" op="editorialHistory" router=\PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
			{translate key="about.editorialMasthead.linkToEditorialHistory" url=$editorialHistoryUrl}
		</p>
		{if $reviewers->count()}
			<hr class="my-8 border-border-subtle dark:border-gold-500/15">
			<h2 class="font-display text-xl font-bold text-maroon-900 dark:text-gold-300 mb-2">{translate key="common.editorialMasthead.peerReviewers"}</h2>
			<p class="text-sm text-ink-600 dark:text-ivory-50/75 mb-4">{translate key="common.editorialMasthead.peerReviewers.description" year=$previousYear}</p>
			<ul class="user_listing grid gap-3 sm:grid-cols-2" role="list">
			{foreach from=$reviewers item="reviewer"}
				<li class="p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
					{strip}
						<div class="name font-semibold text-ink-900 dark:text-ivory-50">
							{$reviewer->getFullName()|escape}
							{if $reviewer->getData('orcid')}
								<span class="orcid ml-1 align-middle">
									<a href="{$reviewer->getData('orcid')|escape}" target="_blank" rel="noopener noreferrer" aria-label="{translate key="common.editorialHistory.page.orcidLink" name=$reviewer->getFullName()|escape}">
										{if $reviewer->hasVerifiedOrcid()}{$orcidIcon}{else}<span class="text-xs font-semibold text-maroon-800 dark:text-gold-300 underline">ORCID</span>{/if}
									</a>
								</span>
							{/if}
						</div>
						{if !empty($reviewer->getLocalizedData('affiliation'))}
							<div class="affiliation text-sm text-ink-600 dark:text-ivory-50/75 mt-1">{$reviewer->getLocalizedData('affiliation')|escape}</div>
						{/if}
						{if $reviewer->getCountryLocalized()}
							<div class="country text-sm text-ink-600 dark:text-ivory-50/75">{$reviewer->getCountryLocalized()|escape}</div>
						{/if}
					{/strip}
				</li>
			{/foreach}
			</ul>
		{/if}
	</div>
</div>
{include file="frontend/components/footer.tpl"}
