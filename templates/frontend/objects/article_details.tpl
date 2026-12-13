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
							<div class="flex flex-wrap items-center gap-2" role="tablist" aria-label="{translate key="article.abstract"}">
								{foreach from=$abstractLocales item=absLocale name=absTabs}
									<button type="button" role="tab" aria-selected="{if $smarty.foreach.absTabs.first}true{else}false{/if}" data-ay-abstract-tab="abs-{$absLocale|escape}" class="ay-abs-tab px-3 py-1.5 rounded-full text-xs font-semibold cursor-pointer transition-colors {if $smarty.foreach.absTabs.first}bg-maroon-900 text-surface-white border border-maroon-900{else}bg-ivory-50 dark:bg-maroon-950 text-ink-900 dark:text-gold-300 border border-border-subtle dark:border-gold-500/20{/if}">
										{if isset($locales[$absLocale])}{$locales[$absLocale]|escape}{else}{$absLocale|escape}{/if}
									</button>
								{/foreach}
							</div>
						{/if}
					</div>

					{if $abstractLocales|@count > 1}
						{foreach from=$abstractLocales item=absLocale name=absPanels}
							<div id="abs-{$absLocale|escape}" class="ay-abs-panel value pkp_prose text-ink-700 dark:text-ivory-50/85 leading-relaxed max-w-none"{if !$smarty.foreach.absPanels.first} hidden{/if}{if $locales.$absLocale@metadata.dir|default:"ltr" == "rtl"} dir="rtl"{/if}>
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

			{if $primaryGalleys}
				{assign var=ayPreviewGalley value=$primaryGalleys[0]}
				{capture assign="ayPreviewDownloadUrl"}{url page="article" op="download" path=$article->getBestId()|to_array:$ayPreviewGalley->getBestGalleyId()}{/capture}
				{capture assign="ayPreviewViewUrl"}{url page="article" op="view" path=$article->getBestId()|to_array:$ayPreviewGalley->getBestGalleyId()}{/capture}
				{assign var="ayPreviewIsPdf" value=false}
				{if $ayPreviewGalley->getFileType() == 'application/pdf' || $ayPreviewGalley->getGalleyLabel()|lower == 'pdf'}
					{assign var="ayPreviewIsPdf" value=true}
				{/if}
				<section class="item fulltext-preview bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-md p-5 sm:p-6 shadow-card-royal flex flex-col gap-4">
					<div class="flex flex-wrap items-center justify-between gap-3 border-b border-border-subtle dark:border-gold-500/15 pb-3">
						<h2 class="font-display text-xl sm:text-2xl font-bold text-maroon-900 dark:text-gold-300">{translate key="plugins.themes.ayarrasuli.article.fullTextPreview"}</h2>
						<span class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-ivory-50 dark:bg-maroon-950/40 border border-border-subtle dark:border-gold-500/15 text-xs font-semibold text-maroon-700 dark:text-gold-300">
							<i class="bx {if $ayPreviewIsPdf}bxs-file-pdf{else}bx-file{/if}" aria-hidden="true"></i>
							<span>{$ayPreviewGalley->getGalleyLabel()|escape}</span>
						</span>
					</div>
					<div class="rounded-md border border-border-subtle dark:border-gold-500/15 bg-ivory-50 dark:bg-maroon-950/30 overflow-hidden">
						<iframe
							src="{if $ayPreviewIsPdf}{$baseUrl}/plugins/generic/pdfJsViewer/pdf.js/web/viewer.html?file={$ayPreviewDownloadUrl|escape:"url"}{else}{$ayPreviewViewUrl}{/if}"
							title="{translate key="plugins.themes.ayarrasuli.article.fullTextPreview"}"
							class="w-full bg-white dark:bg-maroon-950"
							style="height:75vh; min-height:560px;"
							loading="lazy"
							allowfullscreen>
						</iframe>
					</div>
					<div class="flex flex-wrap items-center gap-3">
						{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$ayPreviewGalley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency')}
					</div>
				</section>
			{/if}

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
		</div>

		<aside class="lg:col-span-4 min-w-0">
			<div class="space-y-5 lg:sticky lg:top-24">
				{if $primaryGalleys || $supplementaryGalleys}
					<section class="relative bg-maroon-900 text-surface-white border border-gold-500/35 rounded-md p-5 shadow-gold-glow">
						<span class="absolute top-0 left-0 w-4 h-4 border-t-2 border-l-2 border-gold-400 pointer-events-none" aria-hidden="true"></span>
						<span class="absolute bottom-0 right-0 w-4 h-4 border-b-2 border-r-2 border-gold-400 pointer-events-none" aria-hidden="true"></span>
						<div class="flex items-center gap-3 mb-4">
							<i class="bx bxs-file-pdf text-gold-400 text-2xl" aria-hidden="true"></i>
							<h2 class="font-display text-lg font-bold text-gold-300">{translate key="plugins.themes.ayarrasuli.article.fullText"}</h2>
						</div>
						{if $primaryGalleys}
							<ul class="value galleys_links flex flex-col gap-2 list-none p-0 m-0">
								{foreach from=$primaryGalleys item=galley}
									<li>{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley purchaseFee=$currentJournal->getData('purchaseArticleFee') purchaseCurrency=$currentJournal->getData('currency')}</li>
								{/foreach}
							</ul>
						{/if}
						{if $supplementaryGalleys}
							<div class="mt-4 pt-4 border-t border-gold-500/20">
								<h3 class="font-display text-sm font-bold text-gold-300 mb-3">{translate key="submission.additionalFiles"}</h3>
								<ul class="value supplementary_galleys_links flex flex-col gap-2 list-none p-0 m-0">
									{foreach from=$supplementaryGalleys item=galley}
										<li>{include file="frontend/objects/galley_link.tpl" parent=$article publication=$publication galley=$galley isSupplementary="1"}</li>
									{/foreach}
								</ul>
							</div>
						{/if}
						{assign var="ayPubYear" value=""}
						{if $publication->getData('datePublished')}
							{assign var="ayPubYear" value=$publication->getData('datePublished')|substr:0:4}
						{elseif $issue && $issue->getData('year')}
							{assign var="ayPubYear" value=$issue->getData('year')}
						{/if}
						{capture assign="ayCitationPlain"}{strip}
							{if $publication->getData('authors')}
								{foreach from=$publication->getData('authors') item=author name=ayCiteAuthors}
									{$author->getFullName(false, true)|escape}{if !$smarty.foreach.ayCiteAuthors.last}, {/if}
								{/foreach}
							{/if}
							{if $ayPubYear} ({$ayPubYear|escape}).{/if}
							{' '}{$publication->getLocalizedTitle(null, 'text')|strip_unsafe_html}.
							{if $currentJournal} {$currentJournal->getLocalizedName()|escape}{/if}{if $issue}, {$issue->getIssueIdentification()|strip_tags|escape}{/if}{if $publication->getData('pages')}, {$publication->getData('pages')|escape}{/if}.
							{if $doiObject} {$doiObject->getData('resolvingUrl')|escape}{/if}
						{/strip}{/capture}
						{capture assign="ayCitationHtml"}{strip}
							{if $publication->getData('authors')}
								{foreach from=$publication->getData('authors') item=author name=ayCiteAuthors}
									{$author->getFullName(false, true)|escape}{if !$smarty.foreach.ayCiteAuthors.last}, {/if}
								{/foreach}
							{/if}
							{if $ayPubYear} ({$ayPubYear|escape}).{/if}
							{' '}{$publication->getLocalizedTitle(null, 'text')|strip_unsafe_html}.
							{if $currentJournal} <em>{$currentJournal->getLocalizedName()|escape}</em>{/if}{if $issue}, {$issue->getIssueIdentification()|strip_tags|escape}{/if}{if $publication->getData('pages')}, {$publication->getData('pages')|escape}{/if}.
							{if $doiObject} {$doiObject->getData('resolvingUrl')|escape}{/if}
						{/strip}{/capture}
						{if $ayCitationPlain|trim}
						<button type="button" data-ay-cite-open class="mt-4 w-full flex items-center justify-between px-4 py-3 rounded bg-maroon-950/60 border border-gold-500/25 text-ivory-50 hover:border-gold-400 hover:bg-maroon-800 transition-colors min-h-[44px]" data-citation="{$ayCitationPlain|escape:'html'}" data-cite-title-label="{translate key="plugins.themes.ayarrasuli.article.cite"|escape}" data-copy-label="{translate key="plugins.themes.ayarrasuli.article.copyCitation"|escape}" data-copied-label="{translate key="plugins.themes.ayarrasuli.article.copied"|escape}">
							<span class="inline-flex items-center gap-2">
								<i class="bx bx-quote-alt-right text-gold-400 text-lg" aria-hidden="true"></i>
								<span class="font-headline text-sm font-semibold">{translate key="plugins.themes.ayarrasuli.article.cite"}</span>
							</span>
							<i class="bx bx-chevron-right text-gold-400" aria-hidden="true"></i>
						</button>
						{/if}
					</section>
				{/if}

				<section class="item article-meta bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-md p-5 shadow-card-royal">
					<h2 class="font-display text-lg font-bold text-maroon-900 dark:text-gold-300 mb-4">{translate key="plugins.themes.ayarrasuli.article.metadata"}</h2>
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
				</section>

				{if (isset($ayCitationPlain) && $ayCitationPlain|trim) || $licenseTerms || $licenseUrl}
					<section class="item copyright bg-surface-white dark:bg-maroon-900/20 border border-border-subtle dark:border-gold-500/15 rounded-md p-5 shadow-card-royal">
						<h2 class="font-display text-lg font-bold text-maroon-900 dark:text-gold-300 mb-3">{translate key="plugins.themes.ayarrasuli.article.howToCite"}</h2>
						{if isset($ayCitationHtml) && $ayCitationHtml|trim}
							<p class="text-sm text-ink-700 dark:text-ivory-50/85 bg-ivory-50 dark:bg-maroon-950/40 p-3 rounded border border-border-subtle dark:border-gold-500/10 select-all break-words">{$ayCitationHtml}</p>
						{/if}
						{if $licenseUrl || $licenseTerms}
						<div class="mt-4 pt-4 border-t border-border-subtle dark:border-gold-500/15">
							<h3 class="text-xs font-semibold tracking-[0.12em] uppercase text-gold-600 dark:text-gold-300 mb-2">{translate key="submission.license"}</h3>
							{if $licenseUrl}
								{if $ccLicenseBadge}
									{$ccLicenseBadge}
								{else}
									<a class="text-maroon-800 dark:text-gold-300 hover:underline break-all text-sm" href="{$licenseUrl|escape}">{$licenseUrl|escape}</a>
								{/if}
							{/if}
							{if $licenseTerms}<div class="value text-sm text-ink-600 dark:text-ivory-50/80 mt-2">{$licenseTerms|strip_unsafe_html}</div>{/if}
						</div>
						{/if}
					</section>
				{/if}

				{call_hook name="Templates::Article::Details"}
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
