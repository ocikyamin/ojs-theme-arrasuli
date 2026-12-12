{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/article_summary.tpl
 *}
{assign var=publication value=$article->getCurrentPublication()}
{assign var=articlePath value=$publication->getData('urlPath')|default:$article->getId()}
{if !$heading}{assign var="heading" value="h3"}{/if}
{if (!$section.hideAuthor && $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_DEFAULT) || $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_SHOW}
	{assign var="showAuthor" value=true}
{/if}

<article class="obj_article_summary group bg-surface-white dark:bg-maroon-900/30 border border-border-subtle dark:border-gold-500/15 rounded-xl p-4 sm:p-5 shadow-card-royal hover:shadow-lg transition-shadow duration-200">
	<div class="flex gap-4">
		{if $publication->getLocalizedData('coverImage')}
			<div class="cover shrink-0 w-20 sm:w-24">
				<a {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}"{else}href="{url page="article" op="view" path=$articlePath}"{/if}" class="block rounded-lg overflow-hidden border border-border-subtle dark:border-gold-500/15 focus:outline-none focus:ring-2 focus:ring-gold-500">
					{assign var="coverImage" value=$publication->getLocalizedData('coverImage')}
					<img class="w-full h-28 sm:h-32 object-cover" src="{$publication->getLocalizedCoverImageUrl($article->getData('contextId'))|escape}" alt="{$coverImage.altText|escape|default:''}" loading="lazy">
				</a>
			</div>
		{/if}
		<div class="min-w-0 flex-1">
			<{$heading} class="title font-display text-base sm:text-lg font-bold leading-snug text-maroon-900 dark:text-ivory-50">
				<a id="article-{$article->getId()}" class="hover:text-gold-600 dark:hover:text-gold-300 focus:outline-none focus:ring-2 focus:ring-gold-500 rounded-sm" {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}"{else}href="{url page="article" op="view" path=$articlePath}"{/if}>
					{if $currentContext}
						{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
						{assign var=localizedSubtitle value=$publication->getLocalizedSubtitle(null, 'html')|strip_unsafe_html}
						{if $localizedSubtitle}<span class="subtitle block mt-1 text-sm font-medium text-ink-600 dark:text-ivory-50/75">{$localizedSubtitle}</span>{/if}
					{else}
						{$publication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
						<span class="subtitle block mt-1 text-sm font-medium text-ink-600 dark:text-ivory-50/75">{$journal->getLocalizedName()|escape}</span>
					{/if}
				</a>
			</{$heading}>

			{assign var=submissionPages value=$publication->getData('pages')}
			{assign var=submissionDatePublished value=$publication->getData('datePublished')}
			{if $showAuthor || $submissionPages || ($submissionDatePublished && $showDatePublished)}
				<div class="meta mt-2 flex flex-wrap items-center gap-x-3 gap-y-1 text-xs sm:text-sm text-ink-600 dark:text-ivory-50/75">
					{if $showAuthor}
						<div class="authors inline-flex items-start gap-1.5 min-w-0">
							<i class="bx bx-user text-gold-600 dark:text-gold-400 mt-0.5" aria-hidden="true"></i>
							<span class="min-w-0">{$publication->getAuthorString($authorUserGroups)|escape}</span>
						</div>
					{/if}
					{if $submissionDatePublished && $showDatePublished}
						<div class="published inline-flex items-center gap-1.5">
							<i class="bx bx-calendar text-gold-600 dark:text-gold-400" aria-hidden="true"></i>
							<span>{$submissionDatePublished|date_format:$dateFormatShort}</span>
						</div>
					{/if}
					{if $submissionPages}
						<div class="pages inline-flex items-center gap-1.5">
							<i class="bx bx-file-blank text-gold-600 dark:text-gold-400" aria-hidden="true"></i>
							<span>{$submissionPages|escape}</span>
						</div>
					{/if}
				</div>
			{/if}

			{if !$hideGalleys}
				{assign var=hasGalleys value=false}
				{foreach from=$publication->getData('galleys') item=galley}{assign var=hasGalleys value=true}{/foreach}
				{if $hasGalleys}
					<ul class="galleys_links mt-3 flex flex-wrap gap-2" aria-label="{translate key="submission.galleys"}">
						{foreach from=$publication->getData('galleys') item=galley}
							{if $primaryGenreIds}
								{assign var="file" value=$galley->getFile()}
								{if !$galley->getData('urlRemote') && !($file && in_array($file->getGenreId(), $primaryGenreIds))}
									{continue}
								{/if}
							{/if}
							<li>
								{assign var="hasArticleAccess" value=$hasAccess}
								{if $currentContext->getSetting('publishingMode') == APP\journal\Journal::PUBLISHING_MODE_OPEN || $publication->getData('accessStatus') == APP\submission\Submission::ARTICLE_ACCESS_OPEN}
									{assign var="hasArticleAccess" value=1}
								{/if}
								{assign var="id" value="article-{$article->getId()}-galley-{$galley->getId()}"}
								{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication id=$id labelledBy="{$id} article-{$article->getId()}" hasAccess=$hasArticleAccess purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency')}
							</li>
						{/foreach}
					</ul>
				{/if}
			{/if}

			{call_hook name="Templates::Issue::Issue::Article"}
		</div>
	</div>
</article>
