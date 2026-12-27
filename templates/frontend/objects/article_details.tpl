{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/article_details.tpl
 *}
{if !$heading}{assign var="heading" value="h3"}{/if}
<article class="obj_article_details">
	{if $publication->getData('status') !== PKP\submission\PKPSubmission::STATUS_PUBLISHED}
	<div class="cmp_notification notice mb-4">
		{capture assign="submissionUrl"}{url page="dashboard" op="editorial" workflowSubmissionId=$article->getId()}{/capture}
		{translate key="submission.viewingPreview" url=$submissionUrl}
	</div>
	{elseif $currentPublication->getId() !== $publication->getId()}
		<div class="cmp_notification notice mb-4">
			{capture assign="latestVersionUrl"}{url page="article" op="view" path=$article->getBestId()}{/capture}
			{translate key="submission.outdatedVersion"
				datePublished=$publication->getData('datePublished')|date_format:$dateFormatShort
				urlRecentVersion=$latestVersionUrl|escape
			}
		</div>
	{/if}

	{assign var=abstracts value=$publication->getData('abstract')}
	{assign var=abstractLocales value=[]}
	{if is_array($abstracts)}
		{foreach from=$abstracts key=absLocale item=absValue}
			{if $absValue|strip_tags|trim != ''}
				{assign var=abstractLocales value=$abstractLocales|@array_merge:[$absLocale]}
			{/if}
		{/foreach}
	{/if}

	<div class="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-10 items-start">
		<div class="lg:col-span-8 flex flex-col gap-6 sm:gap-8 min-w-0">

			{if $abstractLocales|@count > 0 || $publication->getLocalizedData('abstract')}
				<section class="item abstract relative bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 border-l-4 border-l-gold-500 rounded-md p-5 sm:p-6 shadow-card-royal">
					<span class="absolute top-0 right-0 w-4 h-4 border-t-2 border-r-2 border-gold-500 pointer-events-none" aria-hidden="true"></span>
					<div class="flex flex-wrap items-center justify-between gap-4 mb-4 pb-3 border-b border-border-subtle dark:border-gold-500/15">
						<h2 class="label font-display text-xl sm:text-2xl font-bold text-maroon-900 dark:text-gold-300">{translate key="article.abstract"}</h2>
						{if $abstractLocales|@count > 1}
							{assign var=ayDefaultAbsLocale value=""}
							{if $currentLocale && in_array($currentLocale, $abstractLocales)}{assign var=ayDefaultAbsLocale value=$currentLocale}{/if}
							{if !$ayDefaultAbsLocale && $primaryLocale && in_array($primaryLocale, $abstractLocales)}{assign var=ayDefaultAbsLocale value=$primaryLocale}{/if}
							<div class="flex flex-wrap items-center gap-2" role="tablist" aria-label="{translate key="article.abstract"}">
								{foreach from=$abstractLocales item=absLocale name=absTabs}
									{assign var=ayIsActiveAbs value=false}
									{if ($ayDefaultAbsLocale && $absLocale == $ayDefaultAbsLocale) || (!$ayDefaultAbsLocale && $smarty.foreach.absTabs.first)}{assign var=ayIsActiveAbs value=true}{/if}
									<button type="button" role="tab" aria-selected="{if $ayIsActiveAbs}true{else}false{/if}" data-ay-abstract-tab="abs-{$absLocale|escape}" class="ay-abs-tab px-3 py-1.5 rounded-full text-xs font-semibold cursor-pointer transition-colors {if $ayIsActiveAbs}bg-maroon-900 text-surface-white border border-maroon-900{else}bg-ivory-50 dark:bg-maroon-950 text-ink-900 dark:text-gold-300 border border-border-subtle dark:border-gold-500/20{/if}">
										{if isset($locales[$absLocale])}{$locales[$absLocale]|escape}{else}{$absLocale|replace:"_":"-"|upper|escape}{/if}
									</button>
								{/foreach}
							</div>
						{/if}
					</div>

					{if $abstractLocales|@count > 1}
						{assign var=ayDefaultAbsLocale value=""}
						{if $currentLocale && in_array($currentLocale, $abstractLocales)}{assign var=ayDefaultAbsLocale value=$currentLocale}{/if}
						{if !$ayDefaultAbsLocale && $primaryLocale && in_array($primaryLocale, $abstractLocales)}{assign var=ayDefaultAbsLocale value=$primaryLocale}{/if}
						{foreach from=$abstractLocales item=absLocale name=absPanels}
							<div id="abs-{$absLocale|escape}" class="ay-abs-panel value pkp_prose text-ink-700 dark:text-ivory-50/85 leading-relaxed max-w-none"{if ($ayDefaultAbsLocale && $absLocale != $ayDefaultAbsLocale) || (!$ayDefaultAbsLocale && !$smarty.foreach.absPanels.first)} hidden{/if}{if $locales.$absLocale@metadata.dir|default:"ltr" == "rtl"} dir="rtl"{/if}>
								{$publication->getLocalizedData('abstract', $absLocale)|strip_unsafe_html}
							</div>
						{/foreach}
					{else}
						<div class="value pkp_prose text-ink-700 dark:text-ivory-50/85 leading-relaxed max-w-none">
							{$publication->getLocalizedData('abstract')|strip_unsafe_html}
						</div>
					{/if}

					{assign var=ayKeywords value=array()}
					{assign var=ayKwSource value=$keywords|default:array()}
					{if empty($ayKwSource)}
						{assign var=ayKwSource value=$publication->getData('keywords')}
					{/if}
					{if is_array($ayKwSource)}
						{if isset($ayKwSource[$currentLocale]) && is_array($ayKwSource[$currentLocale])}
							{assign var=ayKeywords value=$ayKwSource[$currentLocale]}
						{elseif isset($ayKwSource[$primaryLocale]) && is_array($ayKwSource[$primaryLocale])}
							{assign var=ayKeywords value=$ayKwSource[$primaryLocale]}
						{else}
							{assign var=ayHasLocaleMap value=false}
							{foreach from=$ayKwSource key=kwLocale item=kwList}
								{if is_array($kwList)}{assign var=ayHasLocaleMap value=true}{/if}
							{/foreach}
							{if $ayHasLocaleMap}
								{foreach from=$ayKwSource key=kwLocale item=kwList}
									{if empty($ayKeywords) && is_array($kwList)}{assign var=ayKeywords value=$kwList}{/if}
								{/foreach}
							{else}
								{assign var=ayKeywords value=$ayKwSource}
							{/if}
						{/if}
					{/if}
					{if is_array($ayKeywords) && count($ayKeywords) > 0}
						<div class="item keywords flex flex-wrap items-center gap-2 pt-4 mt-5 border-t border-border-subtle dark:border-gold-500/15">
							<span class="font-label text-label-md text-maroon-700 dark:text-gold-400">{translate key="common.keywords"}:</span>
							{foreach name="keywords" from=$ayKeywords item="keyword"}
								{if is_array($keyword)}
									{foreach from=$keyword item="kw"}
										<span class="inline-flex px-3 py-1 rounded-full bg-ivory-50 dark:bg-maroon-950/40 border border-border-subtle dark:border-gold-500/15 text-xs text-ink-700 dark:text-ivory-50/85">{$kw|escape}</span>
									{/foreach}
								{else}
									<span class="inline-flex px-3 py-1 rounded-full bg-ivory-50 dark:bg-maroon-950/40 border border-border-subtle dark:border-gold-500/15 text-xs text-ink-700 dark:text-ivory-50/85">{$keyword|escape}</span>
								{/if}
							{/foreach}
						</div>
					{/if}
				</section>
			{/if}

			{call_hook name="Templates::Article::Main"}

			{if $parsedCitations || $publication->getData('citationsRaw')}
				<section class="item references bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-md p-5 sm:p-6 shadow-card-royal">
					<h2 class="label font-display text-xl font-bold text-maroon-900 dark:text-gold-300 mb-4">{translate key="submission.citations"}</h2>
					<div class="value pkp_prose text-sm text-ink-600 dark:text-ivory-50/85 space-y-3">
						{if $parsedCitations}
							<ol class="list-decimal pl-5 space-y-2">
								{foreach from=$parsedCitations item="parsedCitation"}
									<li>{$parsedCitation->getCitationWithLinks()|strip_unsafe_html} {call_hook name="Templates::Article::Details::Reference" citation=$parsedCitation}</li>
								{/foreach}
							</ol>
						{else}
							<div class="whitespace-pre-line">{$publication->getData('citationsRaw')|escape}</div>
						{/if}
					</div>
				</section>
			{/if}

			{capture assign="ayArticleFooterHook"}{call_hook name="Templates::Article::Footer::PageFooter"}{/capture}
			{if $ayArticleFooterHook|trim}
				<div class="ay-similar-articles">
					{$ayArticleFooterHook}
				</div>
			{/if}
		</div>

		<aside class="lg:col-span-4 min-w-0">
			<div class="space-y-5 lg:sticky lg:top-24">
				{if $primaryGalleys || $supplementaryGalleys}
					<section class="ay-sidebar-card ay-sidebar-card--maroon-head ay-fulltext-card">
						<div class="ay-sidebar-card__head">
							<i class="bx bxs-file-pdf text-gold-400 text-xl" aria-hidden="true"></i>
							<h2 class="ay-sidebar-card__title">{translate key="plugins.themes.ayarrasuli.article.fullText"}</h2>
						</div>
						<div class="ay-sidebar-card__body">
							{if $primaryGalleys}
								<ul class="value galleys_links flex flex-col gap-2.5 list-none p-0 m-0">
									{foreach from=$primaryGalleys item=galley}
										<li>{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency')}</li>
									{/foreach}
								</ul>
							{/if}
							{if $supplementaryGalleys}
								<div class="{if $primaryGalleys}mt-4 pt-4 border-t border-border-subtle dark:border-gold-500/15{/if}">
									<h3 class="font-display text-sm font-bold text-maroon-900 dark:text-gold-300 mb-3">{translate key="submission.additionalFiles"}</h3>
									<ul class="value supplementary_galleys_links flex flex-col gap-2.5 list-none p-0 m-0">
										{foreach from=$supplementaryGalleys item=galley}
											<li>{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley isSupplementary="1"}</li>
										{/foreach}
									</ul>
								</div>
							{/if}
						</div>
					</section>
				{/if}

				<section class="item article-meta ay-sidebar-card ay-sidebar-card--maroon-head">
					<div class="ay-sidebar-card__head">
						<i class="bx bx-info-circle text-gold-400 text-xl" aria-hidden="true"></i>
						<h2 class="ay-sidebar-card__title">{translate key="plugins.themes.ayarrasuli.article.metadata"}</h2>
					</div>
					<div class="ay-sidebar-card__body">
					<dl class="space-y-3 text-sm">
						{if $publication->getData('datePublished')}
							<div>
								<dt class="text-xs font-semibold tracking-[0.12em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="submissions.published"}</dt>
								<dd class="text-ink-900 dark:text-ivory-50">{$publication->getData('datePublished')|date_format:$dateFormatShort}</dd>
							</div>
						{/if}
						{if $issue}
							<div>
								<dt class="text-xs font-semibold tracking-[0.12em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="issue.issue"}</dt>
								<dd><a class="text-maroon-800 dark:text-gold-300 hover:underline" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">{$issue->getIssueIdentification()|escape}</a></dd>
							</div>
						{/if}
						{if $section}
							<div>
								<dt class="text-xs font-semibold tracking-[0.12em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="section.section"}</dt>
								<dd class="text-ink-900 dark:text-ivory-50">{$section->getLocalizedTitle()|escape}</dd>
							</div>
						{/if}
						{if $doiObject}
							{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
							<div>
								<dt class="text-xs font-semibold tracking-[0.12em] uppercase text-gold-600 dark:text-gold-300 mb-1">{translate key="doi.readerDisplayName"}</dt>
								<dd class="break-all"><a class="text-maroon-800 dark:text-gold-300 hover:underline" href="{$doiUrl}">{$doiUrl}</a></dd>
							</div>
						{/if}
					</dl>
					</div>
				</section>

				{if count($article->getPublishedPublications()) > 1}
					<section class="item versions ay-sidebar-card ay-sidebar-card--maroon-head">
						<div class="ay-sidebar-card__head">
							<i class="bx bx-history text-gold-400 text-xl" aria-hidden="true"></i>
							<h2 class="ay-sidebar-card__title">{translate key="submission.versions"}</h2>
						</div>
						<div class="ay-sidebar-card__body">
							<ul class="space-y-2 text-sm list-none p-0 m-0">
								{foreach from=array_reverse($article->getPublishedPublications()) item=iPublication}
									{capture assign="ayVersionName"}{translate key="submission.versionIdentity" datePublished=$iPublication->getData('datePublished')|date_format:$dateFormatShort version=$iPublication->getData('version')}{/capture}
									<li class="leading-snug">
										{if $iPublication->getId() === $publication->getId()}
											<span class="font-semibold text-ink-900 dark:text-gold-300">{$ayVersionName}</span>
										{elseif $iPublication->getId() === $currentPublication->getId()}
											<a class="text-maroon-800 dark:text-gold-300 hover:underline" href="{url page="article" op="view" path=$article->getBestId()}">{$ayVersionName}</a>
										{else}
											<a class="text-maroon-800 dark:text-gold-300 hover:underline" href="{url page="article" op="view" path=$article->getBestId()|to_array:"version":$iPublication->getId()}">{$ayVersionName}</a>
										{/if}
									</li>
								{/foreach}
							</ul>
						</div>
					</section>
				{/if}

				{capture assign="ayShareUrl"}{url page="article" op="view" path=$article->getBestId()}{/capture}
				{assign var=ayShareTitle value=$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
				<section class="item share ay-sidebar-card ay-sidebar-card--maroon-head">
					<div class="ay-sidebar-card__head">
						<i class="bx bx-share-alt text-gold-400 text-xl" aria-hidden="true"></i>
						<h2 class="ay-sidebar-card__title">{translate key="plugins.themes.ayarrasuli.article.share"}</h2>
					</div>
					<div class="ay-sidebar-card__body">
						<div class="grid grid-cols-2 gap-2">
							<a class="ay-share-link" href="https://wa.me/?text={$ayShareTitle|escape:"url"}%20{$ayShareUrl|escape:"url"}" target="_blank" rel="noopener noreferrer">
								<i class="bx bxl-whatsapp text-lg" aria-hidden="true"></i>
								<span>{translate key="plugins.themes.ayarrasuli.article.shareWhatsapp"}</span>
							</a>
							<a class="ay-share-link" href="https://twitter.com/intent/tweet?url={$ayShareUrl|escape:"url"}&amp;text={$ayShareTitle|escape:"url"}" target="_blank" rel="noopener noreferrer">
								<i class="bx bxl-twitter text-lg" aria-hidden="true"></i>
								<span>{translate key="plugins.themes.ayarrasuli.article.shareX"}</span>
							</a>
							<a class="ay-share-link" href="mailto:?subject={$ayShareTitle|escape:"url"}&amp;body={$ayShareUrl|escape:"url"}">
								<i class="bx bx-envelope text-lg" aria-hidden="true"></i>
								<span>{translate key="plugins.themes.ayarrasuli.article.shareEmail"}</span>
							</a>
							<button type="button" class="ay-share-link" data-ay-share-copy data-share-url="{$ayShareUrl|escape}" data-copy-label="{translate key="plugins.themes.ayarrasuli.article.copyLink"|escape}" data-copied-label="{translate key="plugins.themes.ayarrasuli.article.linkCopied"|escape}">
								<i class="bx bx-link text-lg" aria-hidden="true"></i>
								<span data-ay-share-copy-label>{translate key="plugins.themes.ayarrasuli.article.copyLink"}</span>
							</button>
						</div>
					</div>
				</section>

				{if $licenseUrl || $licenseTerms}
					<section class="item copyright ay-sidebar-card ay-sidebar-card--maroon-head">
						<div class="ay-sidebar-card__head">
							<i class="bx bx-certification text-gold-400 text-xl" aria-hidden="true"></i>
							<h2 class="ay-sidebar-card__title">{translate key="submission.license"}</h2>
						</div>
						<div class="ay-sidebar-card__body">
						{if $licenseUrl}
							{if $ccLicenseBadge}
								<div class="ay-license-badge">{$ccLicenseBadge}</div>
							{else}
								<a class="text-maroon-800 dark:text-gold-300 hover:underline break-all text-sm" href="{$licenseUrl|escape}">{$licenseUrl|escape}</a>
							{/if}
						{/if}
						{if $licenseTerms}<div class="value text-sm text-ink-600 dark:text-ivory-50/80 mt-2">{$licenseTerms|strip_unsafe_html}</div>{/if}
						</div>
					</section>
				{/if}

				{capture assign="ayArticleDetailsHook"}{call_hook name="Templates::Article::Details"}{/capture}
				{if $ayArticleDetailsHook|trim}
					<div class="ay-article-hooked space-y-5">
						{$ayArticleDetailsHook}
					</div>
				{/if}
			</div>
		</aside>
	</div>

	<div id="ay-cite-modal" class="fixed inset-0 z-50 hidden items-center justify-center bg-maroon-950/70 p-4" role="dialog" aria-modal="true" aria-labelledby="ay-cite-modal-title">
		<div class="bg-surface-white dark:bg-maroon-900 border border-gold-500/30 rounded-md max-w-lg w-full p-5 shadow-2xl">
			<div class="flex items-center justify-between gap-4 mb-4">
				<h3 id="ay-cite-modal-title" class="font-display text-lg font-bold text-maroon-900 dark:text-gold-300">{translate key="plugins.themes.ayarrasuli.article.cite"}</h3>
				<button type="button" data-ay-cite-close class="inline-flex items-center justify-center w-10 h-10 rounded hover:bg-ivory-50 dark:hover:bg-maroon-800 text-ink-600 dark:text-gold-300" aria-label="{translate key="common.close"}">
					<i class="bx bx-x text-2xl" aria-hidden="true"></i>
				</button>
			</div>
			<p id="ay-cite-modal-text" class="text-sm text-ink-900 dark:text-ivory-50 bg-ivory-50 dark:bg-maroon-950/40 p-4 rounded border border-border-subtle dark:border-gold-500/15 select-all break-words"></p>
			<div class="mt-4 flex justify-end">
				<button type="button" data-ay-cite-copy class="btn-glossy-gold inline-flex items-center gap-2 px-4 py-2.5 rounded font-semibold min-h-[44px]" data-copy-label="{translate key="plugins.themes.ayarrasuli.article.copyCitation"|escape}" data-copied-label="{translate key="plugins.themes.ayarrasuli.article.copied"|escape}">
					<i class="bx bx-copy" aria-hidden="true"></i>
					<span>{translate key="plugins.themes.ayarrasuli.article.copyCitation"}</span>
				</button>
			</div>
		</div>
	</div>
</article>
