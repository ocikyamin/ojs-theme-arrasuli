{**
 * plugins/themes/ayarrasuli/templates/frontend/components/articleHero.tpl
 *}
<section class="ay-article-hero relative overflow-hidden bg-gradient-to-br from-maroon-900 via-maroon-950 to-maroon-950 text-surface-white border-b border-gold-500/30">
	<div class="absolute inset-0 pointer-events-none hero-radial-mask" aria-hidden="true">
		<svg class="absolute inset-0 w-full h-full" xmlns="http://www.w3.org/2000/svg">
			<defs>
				<pattern id="ay-article-rub-el-hizb" width="96" height="96" patternUnits="userSpaceOnUse">
					<rect x="24" y="24" width="48" height="48" fill="none" stroke="#D4AF37" stroke-opacity="0.14" stroke-width="1"></rect>
					<rect x="24" y="24" width="48" height="48" transform="rotate(45 48 48)" fill="none" stroke="#D4AF37" stroke-opacity="0.14" stroke-width="1"></rect>
					<circle cx="48" cy="48" r="10" fill="none" stroke="#D4AF37" stroke-opacity="0.10" stroke-width="0.75"></circle>
					<path d="M0 48 H16 M80 48 H96 M48 0 V16 M48 80 V96" stroke="#D4AF37" stroke-opacity="0.09" stroke-width="0.75"></path>
				</pattern>
			</defs>
			<rect width="100%" height="100%" fill="url(#ay-article-rub-el-hizb)"></rect>
		</svg>
	</div>
	<div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-10">
		<nav aria-label="{translate key="navigation.breadcrumbLabel"}" class="flex flex-wrap items-center gap-2 text-sm text-gold-300/85 mb-5">
			<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}" class="inline-flex items-center gap-2 hover:text-gold-300 transition-colors min-h-[44px]">
				<i class="bx bx-arrow-back" aria-hidden="true"></i>
				<span class="font-label">{translate key="plugins.themes.ayarrasuli.article.backToIssue"}</span>
			</a>
			<span aria-hidden="true" class="text-gold-500/60">/</span>
			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="hover:text-gold-300">{translate key="navigation.archives"}</a>
			<span aria-hidden="true" class="text-gold-500/60">/</span>
			<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}" class="hover:text-gold-300">{$issue->getIssueIdentification()|escape}</a>
			{if $section}
				<span aria-hidden="true" class="text-gold-500/60">/</span>
				<span class="text-gold-400">{$section->getLocalizedTitle()|escape}</span>
			{/if}
		</nav>

		{assign var=ayIssueCover value=$issue->getLocalizedCoverImageUrl()}
		<div class="{if $ayIssueCover}grid gap-6 sm:gap-8 md:grid-cols-[auto,1fr] md:items-start{/if}">
			{if $ayIssueCover}
				<a class="cover block w-36 sm:w-44 md:w-48 mx-auto md:mx-0 shrink-0" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">
					{capture assign="ayIssueCoverAlt"}{translate key="issue.viewIssueIdentification" identification=$issue->getIssueIdentification()|escape}{/capture}
					<img class="w-full h-auto rounded-lg border border-gold-500/40 shadow-2xl" src="{$ayIssueCover|escape}" alt="{$issue->getLocalizedCoverImageAltText()|escape|default:$ayIssueCoverAlt}">
				</a>
			{/if}

			<div class="min-w-0">

		<div class="flex flex-wrap items-center gap-2 sm:gap-3 mb-5">
			{if $section}
				<span class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-maroon-900/80 border border-gold-500/50 text-gold-300 font-label text-label-sm uppercase tracking-wider">
					<i class="bx bxs-bookmark-star text-gold-400" aria-hidden="true"></i>
					<span>{$section->getLocalizedTitle()|escape}</span>
				</span>
			{/if}
			{if $publication->getData('accessStatus') == \APP\submission\Submission::ARTICLE_ACCESS_OPEN}
				<span class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-surface-white/10 border border-gold-500/30 text-ivory-50 font-label text-label-sm uppercase tracking-wider">
					<i class="bx bx-lock-open-alt text-gold-400" aria-hidden="true"></i>
					<span>{translate key="plugins.themes.ayarrasuli.article.openAccess"}</span>
				</span>
			{/if}
			{if $publication->getData('pages')}
				<span class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-surface-white/5 border border-gold-500/20 text-gold-300 font-label text-label-sm tabular-nums">
					{translate key="plugins.themes.ayarrasuli.article.pages"} {$publication->getData('pages')|escape}
				</span>
			{/if}
		</div>

		<div class="max-w-4xl">
			<h1 class="font-display text-display-lg-mobile md:text-display-lg text-surface-white tracking-tight break-words">
				{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
			</h1>
			{if $publication->getLocalizedData('subtitle')}
				<p class="mt-3 font-headline text-headline-md text-ivory-50/95">{$publication->getLocalizedSubTitle(null, 'html')|strip_unsafe_html}</p>
			{/if}
		</div>

		{if $publication->getData('authors')}
			<div class="mt-6 grid gap-4 sm:grid-cols-2 xl:grid-cols-3">
				{foreach from=$publication->getData('authors') item=author}
					<div class="flex items-start gap-3 min-w-0">
						<div class="w-10 h-10 rounded-full bg-maroon-800 border border-gold-500/50 flex items-center justify-center text-gold-300 font-bold shrink-0" aria-hidden="true">
							{$author->getLocalizedData('givenName')|default:$author->getFullName(false)|truncate:1:""|escape|upper}
						</div>
						<div class="min-w-0">
							<p class="font-headline text-sm sm:text-base text-gold-300 font-semibold break-words">
								{$author->getFullName()|escape}
								{if $publication->getData('primaryContactId') == $author->getId()}
									<span class="text-gold-400" aria-label="{translate key="plugins.themes.ayarrasuli.article.correspondingAuthor"}" title="{translate key="plugins.themes.ayarrasuli.article.correspondingAuthor"}">*</span>
								{/if}
								{if $author->getData('orcid')}
									<a class="inline-flex align-middle ml-1 text-gold-400 hover:text-gold-300" href="{$author->getData('orcid')|escape}" target="_blank" rel="noopener" aria-label="ORCID">
										{if $author->hasVerifiedOrcid()}{$orcidIcon}{else}{$orcidUnauthenticatedIcon}{/if}
									</a>
								{/if}
							</p>
							{assign var="authorAffiliation" value=""}
							{if count($author->getAffiliations()) > 0}
								{capture assign="authorAffiliation"}{strip}
									{assign var="renderedAffiliation" value=false}
									{foreach from=$author->getAffiliations() item="affiliation"}
										{if $affiliation->getLocalizedName() || $affiliation->getRor()}
											{if $renderedAffiliation}{translate key="common.commaListSeparator"}{/if}
											{if $affiliation->getLocalizedName()}{$affiliation->getLocalizedName()|escape}{/if}
											{assign var="renderedAffiliation" value=true}
										{/if}
									{/foreach}
								{/strip}{/capture}
							{/if}
							{if !$authorAffiliation}
								{assign var="authorAffiliation" value=$author->getLocalizedData('affiliation')}
							{/if}
							{if !$authorAffiliation}
								{assign var="affRaw" value=$author->getData('affiliation')}
								{if is_array($affRaw)}
									{if isset($affRaw[$currentLocale])}
										{assign var="authorAffiliation" value=$affRaw[$currentLocale]}
									{elseif isset($affRaw[$primaryLocale])}
										{assign var="authorAffiliation" value=$affRaw[$primaryLocale]}
									{/if}
								{elseif $affRaw}
									{assign var="authorAffiliation" value=$affRaw}
								{/if}
							{/if}
							{if $authorAffiliation}
								<p class="text-sm text-ivory-50/80 break-words">{$authorAffiliation|escape}</p>
							{/if}
							{assign var=ayAuthorBio value=$author->getLocalizedData('biography')}
							{if $ayAuthorBio|strip_tags|trim}
								<details class="ay-author-bio mt-2">
									<summary class="inline-flex items-center gap-1.5 cursor-pointer list-none text-xs font-semibold text-gold-400 hover:text-gold-300 min-h-[28px]">
										<i class="bx bx-chevron-down transition-transform" aria-hidden="true"></i>
										<span>{translate key="submission.authorBiography"}</span>
									</summary>
									<div class="mt-2 text-sm text-ivory-50/80 leading-relaxed">{$ayAuthorBio|strip_unsafe_html}</div>
								</details>
							{/if}
						</div>
					</div>
				{/foreach}
			</div>
		{/if}

		<div class="mt-6 pt-4 border-t border-gold-500/20 flex flex-wrap items-center gap-x-5 gap-y-2 text-sm text-gold-300/90">
			{if $publication->getData('datePublished')}
				<span class="inline-flex items-center gap-2 tabular-nums">
					<i class="bx bx-calendar-check text-gold-400" aria-hidden="true"></i>
					<span>{translate key="plugins.themes.ayarrasuli.article.published"}: {$publication->getData('datePublished')|date_format:$dateFormatShort}</span>
				</span>
			{/if}
			{if $publication->getData('dateSubmitted')}
				<span class="inline-flex items-center gap-2 tabular-nums">
					<i class="bx bx-history text-gold-400" aria-hidden="true"></i>
					<span>{translate key="plugins.themes.ayarrasuli.article.received"}: {$publication->getData('dateSubmitted')|date_format:$dateFormatShort}</span>
				</span>
			{/if}
			{if $publication->getData('dateAccepted')}
				<span class="inline-flex items-center gap-2 tabular-nums">
					<i class="bx bx-check-circle text-gold-400" aria-hidden="true"></i>
					<span>{translate key="plugins.themes.ayarrasuli.article.accepted"}: {$publication->getData('dateAccepted')|date_format:$dateFormatShort}</span>
				</span>
			{/if}
			{if $doiObject}
				{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
				<a href="{$doiUrl}" class="inline-flex items-center gap-2 text-gold-400 hover:text-gold-300 break-all">
					<i class="bx bx-link-alt shrink-0" aria-hidden="true"></i>
					<span>{$doiUrl}</span>
				</a>
			{/if}
		</div>

			</div>
		</div>
	</div>
</section>
