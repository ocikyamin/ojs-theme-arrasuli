{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/article_summary.tpl
 *}
{assign var=publication value=$article->getCurrentPublication()}
{assign var=articlePath value=$publication->getData('urlPath')|default:$article->getId()}
{if !$heading}{assign var="heading" value="h3"}{/if}
{if (!$section.hideAuthor && $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_DEFAULT) || $publication->getData('hideAuthor') == APP\submission\Submission::AUTHOR_TOC_SHOW}
	{assign var="showAuthor" value=true}
{/if}

{assign var="ayDoiObject" value=$publication->getData('doiObject')}
{if !$ayDoiObject && $article->getCurrentPublication()}
	{assign var="ayDoiObject" value=$article->getCurrentPublication()->getData('doiObject')}
{/if}
{assign var="ayAbstract" value=$publication->getLocalizedData('abstract')|strip_unsafe_html|trim}
{assign var="aySubtitle" value=$publication->getLocalizedData('subtitle')}
{assign var="ayPages" value=$publication->getData('pages')}
{assign var="aySectionTitle" value=""}
{if $section && $section.title}{assign var="aySectionTitle" value=$section.title}{/if}

{* build author + affiliation display *}
{capture assign="ayAuthorLine"}{strip}
	{if $showAuthor}
		{foreach from=$publication->getData('authors') item=author name=aySumAuthors}
			{$author->getFullName()|escape}{if !$smarty.foreach.aySumAuthors.last} &bull; {/if}
		{/foreach}
	{/if}
{/strip}{/capture}
{capture assign="ayAffilLine"}{strip}
	{if $showAuthor}
		{assign var="ayAffPrinted" value=false}
		{foreach from=$publication->getData('authors') item=author}
			{if !$ayAffPrinted}
				{if $author->getLocalizedAffiliationNamesAsString()}
					{$author->getLocalizedAffiliationNamesAsString(null, ', ')|escape}
					{assign var="ayAffPrinted" value=true}
				{elseif $author->getLocalizedData('affiliation')}
					{$author->getLocalizedData('affiliation')|escape}
					{assign var="ayAffPrinted" value=true}
				{/if}
			{/if}
		{/foreach}
	{/if}
{/strip}{/capture}

{* citation for cite button *}
{assign var="ayCiteYear" value=""}
{if $publication->getData('datePublished')}
	{assign var="ayCiteYear" value=$publication->getData('datePublished')|substr:0:4}
{elseif $issue}
	{assign var="ayCiteYear" value=$issue->getYear()}
{/if}
{capture assign="ayCiteText"}{strip}
	{if $publication->getData('authors')}
		{foreach from=$publication->getData('authors') item=author name=ayCiteA}
			{$author->getFullName(false, true)|escape}{if !$smarty.foreach.ayCiteA.last}, {/if}
		{/foreach}
	{/if}
	{if $ayCiteYear} ({$ayCiteYear|escape}).{/if}
	{' '}{$publication->getLocalizedTitle(null, 'text')|strip_unsafe_html}.
	{if $currentJournal} {$currentJournal->getLocalizedName()|escape}{/if}{if $issue}, {$issue->getIssueIdentification()|strip_tags|escape}{/if}{if $ayPages}, {$ayPages|escape}{/if}.
	{if $ayDoiObject} {$ayDoiObject->getData('resolvingUrl')|escape}{/if}
{/strip}{/capture}

{* primary galley (PDF first) *}
{assign var="ayPrimaryGalley" value=null}
{foreach from=$publication->getData('galleys') item=galley}
	{if !$ayPrimaryGalley}
		{assign var="ayPrimaryGalley" value=$galley}
	{/if}
	{if $galley->getFileType() == 'application/pdf' || $galley->getGalleyLabel()|lower == 'pdf'}
		{assign var="ayPrimaryGalley" value=$galley}
	{/if}
{/foreach}
{if $ayPrimaryGalley}
	{assign var="hasArticleAccess" value=$hasAccess}
	{if $currentContext && ($currentContext->getSetting('publishingMode') == APP\journal\Journal::PUBLISHING_MODE_OPEN || $publication->getData('accessStatus') == APP\submission\Submission::ARTICLE_ACCESS_OPEN)}
		{assign var="hasArticleAccess" value=1}
	{/if}
	{capture assign="ayGalleyUrl"}{strip}
		{if $journal}
			{url journal=$journal->getPath() page="article" op="view" path=$articlePath|to_array:$ayPrimaryGalley->getBestGalleyId()}
		{else}
			{url page="article" op="view" path=$articlePath|to_array:$ayPrimaryGalley->getBestGalleyId()}
		{/if}
	{/strip}{/capture}
{/if}

<article class="obj_article_summary article-card bg-surface-white dark:bg-maroon-900/30 border border-border-subtle dark:border-gold-500/15 border-l-4 border-l-transparent hover:border-l-gold-500 rounded-md p-4 sm:p-5 shadow-card-royal transition-colors duration-150">
	<header class="flex flex-col gap-2 mb-3">
		<div class="flex flex-wrap items-center justify-between gap-2">
			<div class="flex flex-wrap items-center gap-x-3 gap-y-1">
				{if $aySectionTitle}
					<span class="font-label text-[11px] sm:text-xs font-semibold uppercase tracking-[0.14em] text-maroon-700 dark:text-gold-400">{$aySectionTitle|escape}</span>
				{else}
					<span class="font-label text-[11px] sm:text-xs font-semibold uppercase tracking-[0.14em] text-maroon-700 dark:text-gold-400">{translate key="article.article"}</span>
				{/if}
				{if $showDatePublished && $publication->getData('datePublished')}
					<span class="inline-flex items-center gap-1.5 text-xs sm:text-sm text-ink-600 dark:text-ivory-50/75 tabular-nums">
						<i class="bx bx-calendar text-gold-600 dark:text-gold-400" aria-hidden="true"></i>
						<span>{$publication->getData('datePublished')|date_format:$dateFormatShort}</span>
					</span>
				{/if}
			</div>
			{if $ayPages}
				<span class="inline-flex items-center gap-1.5 text-xs sm:text-sm text-ink-600 dark:text-ivory-50/75 tabular-nums">
					<i class="bx bx-file-blank text-gold-600 dark:text-gold-400" aria-hidden="true"></i>
					<span>{translate key="plugins.themes.ayarrasuli.article.pages"} {$ayPages|escape}</span>
				</span>
			{/if}
		</div>

		<{$heading} class="title font-headline text-lg sm:text-[1.35rem] font-bold leading-snug text-maroon-900 dark:text-gold-300">
			<a id="article-{$article->getId()}" class="hover:text-gold-700 dark:hover:text-gold-200 focus:outline-none focus:ring-2 focus:ring-gold-500 rounded-sm" {if $journal}href="{url journal=$journal->getPath() page="article" op="view" path=$articlePath}"{else}href="{url page="article" op="view" path=$articlePath}"{/if}>
				{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
			</a>
		</{$heading}>

		{if $ayAuthorLine || $ayAffilLine}
			<div class="flex flex-wrap items-center gap-x-4 gap-y-1 text-sm text-ink-600 dark:text-ivory-50/75">
				{if $ayAuthorLine}
					<span class="inline-flex items-center gap-1.5 min-w-0">
						<i class="bx bx-user text-maroon-700 dark:text-gold-400" aria-hidden="true"></i>
						<span class="min-w-0 break-words">{$ayAuthorLine}</span>
					</span>
				{/if}
				{if $ayAffilLine}
					<span class="inline-flex items-center gap-1.5 min-w-0">
						<i class="bx bx-buildings text-maroon-700 dark:text-gold-400" aria-hidden="true"></i>
						<span class="min-w-0 break-words">{$ayAffilLine}</span>
					</span>
				{/if}
			</div>
		{/if}
	</header>

	<div class="flex flex-wrap items-center gap-2 mb-3">
		{if $ayDoiObject}
			{assign var="ayDoiUrl" value=$ayDoiObject->getData('resolvingUrl')|escape}
			<a href="{$ayDoiUrl}" class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded bg-ivory-50 dark:bg-maroon-950 border border-border-subtle dark:border-gold-500/20 text-maroon-900 dark:text-gold-300 hover:border-gold-500 transition-colors duration-150">
				<i class="bx bx-link-alt text-gold-600 dark:text-gold-400" aria-hidden="true"></i>
				<span class="font-label text-[11px] sm:text-xs font-semibold tabular-nums break-all">DOI: {$ayDoiObject->getDoi()|escape}</span>
			</a>
		{/if}
		{if $aySubtitle}
			<span class="font-arabic text-sm text-maroon-800 dark:text-gold-300" dir="auto">{$aySubtitle|strip_unsafe_html|truncate:60:"…"}</span>
		{/if}
	</div>

	{if $ayAbstract}
		<div id="abstract-{$article->getId()}" hidden class="mb-3 p-3 sm:p-4 rounded bg-ivory-50 dark:bg-maroon-950/50 border border-border-subtle dark:border-gold-500/15">
			<div class="text-sm text-ink-600 dark:text-ivory-50/80 leading-relaxed max-w-none">
				{$ayAbstract|truncate:420:"…"}
			</div>
		</div>
	{/if}

	<footer class="flex flex-wrap items-center gap-2 pt-3 border-t border-border-subtle dark:border-gold-500/15">
		{if $ayAbstract}
			<button type="button" data-abstract-target="abstract-{$article->getId()}" class="toggle-abstract inline-flex items-center gap-1.5 px-3 py-2 min-h-[44px] rounded border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950 text-maroon-900 dark:text-gold-300 hover:bg-maroon-900 hover:text-surface-white dark:hover:bg-gold-500 dark:hover:text-maroon-950 transition-colors duration-150 cursor-pointer" aria-expanded="false" aria-controls="abstract-{$article->getId()}">
				<i class="bx bx-book-open" aria-hidden="true"></i>
				<span class="font-label text-xs font-semibold">{translate key="article.abstract"}</span>
			</button>
		{else}
			<a href="{if $journal}{url journal=$journal->getPath() page="article" op="view" path=$articlePath}{else}{url page="article" op="view" path=$articlePath}{/if}" class="inline-flex items-center gap-1.5 px-3 py-2 min-h-[44px] rounded border border-border-subtle dark:border-gold-500/20 bg-ivory-50 dark:bg-maroon-950 text-maroon-900 dark:text-gold-300 hover:bg-maroon-900 hover:text-surface-white transition-colors duration-150">
				<i class="bx bx-book-open" aria-hidden="true"></i>
				<span class="font-label text-xs font-semibold">{translate key="article.abstract"}</span>
			</a>
		{/if}

		{if $ayPrimaryGalley && !$hideGalleys}
			<a href="{$ayGalleyUrl|trim}" class="inline-flex items-center gap-1.5 px-3 py-2 min-h-[44px] rounded border border-maroon-900/20 dark:border-gold-500/30 bg-ivory-50 dark:bg-maroon-950 text-maroon-900 dark:text-gold-300 hover:bg-maroon-900 hover:text-surface-white dark:hover:bg-gold-500 dark:hover:text-maroon-950 transition-colors duration-150">
				<i class="bx bxs-file-pdf text-maroon-700 dark:text-gold-400" aria-hidden="true"></i>
				<span class="font-label text-xs font-semibold">{$ayPrimaryGalley->getGalleyLabel()|escape}</span>
			</a>
		{/if}

		<button type="button" data-ay-cite-open class="inline-flex items-center gap-1.5 px-3 py-2 min-h-[44px] rounded border border-border-subtle dark:border-gold-500/20 bg-surface-white dark:bg-maroon-900/20 text-ink-900 dark:text-ivory-50 hover:border-gold-600 dark:hover:border-gold-400 transition-colors duration-150 cursor-pointer" data-citation="{$ayCiteText|escape:'html'}" data-cite-title-label="{translate key="plugins.themes.ayarrasuli.article.cite"|escape}" data-copy-label="{translate key="plugins.themes.ayarrasuli.article.copyCitation"|escape}" data-copied-label="{translate key="plugins.themes.ayarrasuli.article.copied"|escape}">
			<i class="bx bx-quote-alt-right text-gold-600 dark:text-gold-400" aria-hidden="true"></i>
			<span class="font-label text-xs font-semibold">{translate key="plugins.themes.ayarrasuli.article.cite"}</span>
		</button>
	</footer>

	{call_hook name="Templates::Issue::Issue::Article"}
</article>
