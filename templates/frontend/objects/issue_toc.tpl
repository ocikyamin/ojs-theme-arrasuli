{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/issue_toc.tpl
 *}
{if !$heading}{assign var="heading" value="h2"}{/if}
{assign var="articleHeading" value="h3"}
{if $heading == "h3"}{assign var="articleHeading" value="h4"}
{elseif $heading == "h4"}{assign var="articleHeading" value="h5"}
{elseif $heading == "h5"}{assign var="articleHeading" value="h6"}{/if}
<div class="obj_issue_toc">
	{if !$issue->getPublished()}
		{include file="frontend/components/notification.tpl" type="warning" messageKey="editor.issues.preview"}
	{/if}

	<div class="heading grid gap-5 md:grid-cols-[auto,1fr] md:items-start mb-6">
		{assign var=issueCover value=$issue->getLocalizedCoverImageUrl()}
		{if $issueCover}
			<a class="cover block w-36 sm:w-44 md:w-48 mx-auto md:mx-0" href="{url op="view" page="issue" path=$issue->getBestIssueId()}">
				{capture assign="defaultAltText"}{translate key="issue.viewIssueIdentification" identification=$issue->getIssueIdentification()|escape}{/capture}
				<img class="w-full h-auto rounded-lg border border-border-subtle dark:border-gold-500/15 shadow-card-royal" src="{$issueCover|escape}" alt="{$issue->getLocalizedCoverImageAltText()|escape|default:$defaultAltText}">
			</a>
		{/if}

		<div class="min-w-0">
			{if $issue->hasDescription()}
				<div class="description pkp_prose text-sm sm:text-base text-ink-600 dark:text-ivory-50/85 mb-4">
					{$issue->getLocalizedDescription()|strip_unsafe_html}
				</div>
			{/if}

			<div class="flex flex-wrap gap-x-4 gap-y-2 text-sm">
				{assign var=ayIssnPlaceholder value=$activeTheme->getOption('issnPlaceholder')}
				{if !$ayIssnPlaceholder}{assign var=ayIssnPlaceholder value="xxxx-xxxx"}{/if}
				<div class="pub_id issn inline-flex items-center gap-2 min-w-0">
					<span class="type font-semibold text-maroon-900 dark:text-gold-300">{translate key="plugins.themes.ayarrasuli.label.issn"}:</span>
					<span class="id break-all text-ink-600 dark:text-ivory-50/85">
						{if $currentJournal && $currentJournal->getData('onlineIssn')}E-ISSN {$currentJournal->getData('onlineIssn')|escape}{elseif $currentJournal && $currentJournal->getData('printIssn')}P-ISSN {$currentJournal->getData('printIssn')|escape}{else}E-ISSN {$ayIssnPlaceholder|escape}{/if}{if $currentJournal && $currentJournal->getData('onlineIssn') && $currentJournal->getData('printIssn')} <span class="opacity-60">|</span> P-ISSN {$currentJournal->getData('printIssn')|escape}{/if}
					</span>
				</div>
				{assign var=doiObject value=$issue->getData('doiObject')}
				{if $doiObject}
					{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
					<div class="pub_id doi inline-flex items-center gap-2 min-w-0">
						<span class="type font-semibold text-maroon-900 dark:text-gold-300">{translate key="doi.readerDisplayName"}:</span>
						<a class="id break-all text-maroon-800 dark:text-gold-200 hover:underline" href="{$doiUrl|escape}">{$doiUrl}</a>
					</div>
				{/if}
				{foreach from=$pubIdPlugins item=pubIdPlugin}
					{assign var=pubId value=$issue->getStoredPubId($pubIdPlugin->getPubIdType())}
					{if $pubId}
						{assign var="resolvingUrl" value=$pubIdPlugin->getResolvingURL($currentJournal->getId(), $pubId)|escape}
						<div class="pub_id {$pubIdPlugin->getPubIdType()|escape} inline-flex items-center gap-2 min-w-0">
							<span class="type font-semibold text-maroon-900 dark:text-gold-300">{$pubIdPlugin->getPubIdDisplayType()|escape}:</span>
							<span class="id break-all">
								{if $resolvingUrl}<a class="text-maroon-800 dark:text-gold-200 hover:underline" href="{$resolvingUrl|escape}">{$resolvingUrl}</a>{else}{$pubId}{/if}
							</span>
						</div>
					{/if}
				{/foreach}
				{if $includeIssuePublishDate && $issue->getDatePublished()}
					<div class="published inline-flex items-center gap-2 text-ink-600 dark:text-ivory-50/75">
						<span class="label font-semibold text-maroon-900 dark:text-gold-300">{translate key="submissions.published"}:</span>
						<span class="value">{$issue->getDatePublished()|date_format:$dateFormatShort}</span>
					</div>
				{/if}
			</div>
		</div>
	</div>

	{if $issueGalleys}
		<div class="galleys mb-6 p-4 rounded-lg bg-ivory-50 dark:bg-maroon-950/30 border border-border-subtle dark:border-gold-500/10">
			<{$heading} id="issueTocGalleyLabel" class="font-display text-base font-bold text-maroon-900 dark:text-gold-300 mb-3">
				{translate key="issue.fullIssue"}
			</{$heading}>
			<ul class="galleys_links flex flex-wrap gap-2">
				{foreach from=$issueGalleys item=galley}
					<li>
						{include file="frontend/objects/galley_link.tpl" parent=$issue labelledBy="issueTocGalleyLabel" purchaseFee=$currentJournal->getData('purchaseIssueFee') purchaseCurrency=$currentJournal->getData('currency')}
					</li>
				{/foreach}
			</ul>
		</div>
	{/if}

	<div class="sections space-y-8">
		{foreach name=sections from=$publishedSubmissions item=section}
			<div class="section">
				{if $section.articles}
					{if $section.title}
						<{$heading} class="font-display text-lg sm:text-xl font-bold text-maroon-900 dark:text-ivory-50 mb-4 pb-2 border-b border-gold-500/20">
							{$section.title|escape}
						</{$heading}>
					{/if}
					<ul class="cmp_article_list articles space-y-4 list-none p-0 m-0">
						{foreach from=$section.articles item=article}
							<li>{include file="frontend/objects/article_summary.tpl" heading=$articleHeading}</li>
						{/foreach}
					</ul>
				{/if}
			</div>
		{/foreach}
	</div>
</div>
