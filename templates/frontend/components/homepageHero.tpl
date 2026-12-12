{**
 * plugins/themes/ayarrasuli/templates/frontend/components/homepageHero.tpl
 *}
{assign var=ayShowHero value=$activeTheme->getOption('showHero')}
{assign var=ayHeroTagline value=$activeTheme->getLocalizedOption('heroTagline')}
{assign var=ayHeroTitle value=$activeTheme->getLocalizedOption('heroTitle')}
{assign var=ayHeroSubtitle value=$activeTheme->getLocalizedOption('heroSubtitle')}
{assign var=ayHeroBadge value=$activeTheme->getLocalizedOption('heroBadgeLabel')}
{assign var=ayHeroArabic value=$activeTheme->getLocalizedOption('heroArabicTitle')}
{assign var=ayShowHeroSearch value=$activeTheme->getOption('showHeroSearch')}
{assign var=ayShowHeroMetrics value=$activeTheme->getOption('showHeroMetrics')}
{assign var=ayHeroDoi value=$activeTheme->getOption('heroDoiPrefix')}
{assign var=ayHeroIndexing value=$activeTheme->getLocalizedOption('heroIndexing')}
{assign var=ayHeroReviewTime value=$activeTheme->getLocalizedOption('heroReviewTime')}
{assign var=ayPrimaryCtaLabel value=$activeTheme->getLocalizedOption('primaryCtaLabel')}
{assign var=ayPrimaryCtaUrl value=$activeTheme->getOption('primaryCtaUrl')}
{assign var=aySecondaryCtaLabel value=$activeTheme->getLocalizedOption('secondaryCtaLabel')}
{assign var=aySecondaryCtaUrl value=$activeTheme->getOption('secondaryCtaUrl')}
{assign var=ayEnablePwa value=$activeTheme->getOption('enablePwa')}
{assign var=ayShowInstall value=$activeTheme->getOption('showInstallButton')}

{if $ayShowHero}
	<section class="ay-hero relative overflow-hidden bg-gradient-to-br from-maroon-900 via-maroon-950 to-maroon-950 text-surface-white border-b border-gold-500/30" aria-label="{translate key="plugins.themes.ayarrasuli.hero.ariaLabel"}">
		<div class="absolute inset-0 pointer-events-none hero-radial-mask" aria-hidden="true">
			<svg class="absolute inset-0 w-full h-full" xmlns="http://www.w3.org/2000/svg">
				<defs>
					<pattern id="ay-rub-el-hizb-grid" width="96" height="96" patternUnits="userSpaceOnUse">
						<rect x="24" y="24" width="48" height="48" fill="none" stroke="#D4AF37" stroke-opacity="0.14" stroke-width="1"></rect>
						<rect x="24" y="24" width="48" height="48" transform="rotate(45 48 48)" fill="none" stroke="#D4AF37" stroke-opacity="0.14" stroke-width="1"></rect>
						<circle cx="48" cy="48" r="10" fill="none" stroke="#D4AF37" stroke-opacity="0.10" stroke-width="0.75"></circle>
						<path d="M0 48 H16 M80 48 H96 M48 0 V16 M48 80 V96" stroke="#D4AF37" stroke-opacity="0.09" stroke-width="0.75"></path>
					</pattern>
				</defs>
				<rect width="100%" height="100%" fill="url(#ay-rub-el-hizb-grid)"></rect>
			</svg>
		</div>
		<div class="absolute -top-24 -right-24 w-72 h-72 rounded-full bg-gold-500/10 blur-3xl pointer-events-none" aria-hidden="true"></div>

		<div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 sm:py-12 lg:py-14">
			<div class="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-10 items-start">
				<div class="lg:col-span-8 flex flex-col items-start gap-5 sm:gap-6 min-w-0">
					<div class="inline-flex items-center gap-2 px-3 sm:px-4 py-1.5 rounded-full bg-maroon-900/80 border border-gold-500/50 text-gold-300 max-w-full">
						<i class="bx bxs-award text-gold-400 shrink-0" aria-hidden="true"></i>
						<span class="font-label text-label-sm tracking-widest uppercase truncate">{if $ayHeroBadge}{$ayHeroBadge|escape}{else}{translate key="plugins.themes.ayarrasuli.hero.defaultBadge"}{/if}</span>
					</div>

					<div class="flex flex-col gap-3 w-full min-w-0">
						<div class="flex flex-wrap items-center gap-x-4 gap-y-2 min-w-0">
							<h1 class="font-display text-display-lg-mobile md:text-display-lg text-glossy-gold tracking-tight break-words">
								{if $ayHeroTitle}{$ayHeroTitle|escape}{else}{$currentJournal->getLocalizedName()|escape}{/if}
							</h1>
							{if $ayHeroArabic}
								<span class="font-arabic text-arabic-accent text-gold-300/90" dir="rtl">{$ayHeroArabic|escape}</span>
							{/if}
						</div>
						<p class="font-headline text-headline-md text-ivory-50">
							{if $ayHeroTagline}{$ayHeroTagline|escape}{else}{translate key="plugins.themes.ayarrasuli.hero.defaultTagline"}{/if}
						</p>
						<div class="font-body text-body-lg text-gold-300/85 max-w-2xl text-pretty">
							{if $ayHeroSubtitle}
								<p>{$ayHeroSubtitle|escape|nl2br}</p>
							{elseif $currentJournal->getLocalizedData('description')}
								{$currentJournal->getLocalizedData('description')|strip_unsafe_html}
							{/if}
						</div>
					</div>

					{if $ayShowHeroSearch}
						<form class="ay-hero-search w-full max-w-2xl" role="search" method="get" action="{url page="search" op="search"}">
							<div class="flex items-center w-full bg-surface-white/10 backdrop-blur-md border border-gold-500/40 rounded-md px-3 sm:px-4 py-1.5 focus-within:border-gold-400 shadow-gold-glow">
								<i class="bx bx-search-alt text-gold-400 text-xl mr-2 sm:mr-3 shrink-0" aria-hidden="true"></i>
								{if $currentContext && $currentContext->getSetting('publishingMode') == \APP\journal\Journal::PUBLISHING_MODE_NONE}
									<input name="query" value="{$searchQuery|default:""|escape}" type="search" aria-label="{translate key="common.search"}" placeholder="{translate key="plugins.themes.ayarrasuli.hero.searchPlaceholder"}" class="w-full bg-transparent border-0 text-surface-white placeholder-gold-300/70 font-body text-body-md focus:ring-0 min-w-0 px-0 py-2">
								{else}
									<input name="query" value="{$searchQuery|default:""|escape}" type="search" aria-label="{translate key="common.search"}" placeholder="{translate key="plugins.themes.ayarrasuli.hero.searchPlaceholder"}" class="w-full bg-transparent border-0 text-surface-white placeholder-gold-300/70 font-body text-body-md focus:ring-0 min-w-0 px-0 py-2">
								{/if}
								<button type="submit" class="btn-glossy-gold inline-flex items-center justify-center px-4 py-2 rounded font-headline text-label-md font-bold shrink-0 min-h-[40px]">
									<span>{translate key="plugins.themes.ayarrasuli.hero.searchButton"}</span>
								</button>
							</div>
						</form>
					{/if}

					<div class="flex flex-col sm:flex-row sm:flex-wrap gap-3 w-full">
						{capture assign="ayDefaultPrimaryUrl"}{url page="about" op="submissions"}{/capture}
						<a href="{if $ayPrimaryCtaUrl}{$ayPrimaryCtaUrl|escape}{else}{$ayDefaultPrimaryUrl}{/if}" class="btn-glossy-gold inline-flex items-center justify-center gap-2 px-5 py-3 rounded-md font-semibold min-h-[44px] focus:outline-none focus:ring-2 focus:ring-gold-300">
							<i class="bx bxs-paper-plane" aria-hidden="true"></i>
							<span>{if $ayPrimaryCtaLabel}{$ayPrimaryCtaLabel|escape}{else}{translate key="plugins.themes.ayarrasuli.hero.defaultPrimaryCta"}{/if}</span>
						</a>
						{capture assign="ayDefaultSecondaryUrl"}{url page="issue" op="current"}{/capture}
						<a href="{if $aySecondaryCtaUrl}{$aySecondaryCtaUrl|escape}{else}{$ayDefaultSecondaryUrl}{/if}" class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-md font-semibold min-h-[44px] border border-gold-500/40 text-gold-200 bg-white/0 hover:bg-white/5 focus:outline-none focus:ring-2 focus:ring-gold-300">
							<i class="bx bx-book-open" aria-hidden="true"></i>
							<span>{if $aySecondaryCtaLabel}{$aySecondaryCtaLabel|escape}{else}{translate key="plugins.themes.ayarrasuli.hero.defaultSecondaryCta"}{/if}</span>
						</a>
						{if $ayEnablePwa && $ayShowInstall}
							<div class="ay-install-root-host"
								data-label="{translate key="plugins.themes.ayarrasuli.install.label"|escape}"
								data-label-short="{translate key="plugins.themes.ayarrasuli.install.labelShort"|escape}"
								data-label-installed="{translate key="plugins.themes.ayarrasuli.install.installed"|escape}"></div>
						{/if}
					</div>

					{if $ayShowHeroMetrics}
						<div class="w-full grid grid-cols-2 sm:grid-cols-4 gap-3 sm:gap-4 pt-1">
							<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
								<div class="flex items-center gap-1.5 text-gold-400 mb-1">
									<i class="bx bx-barcode" aria-hidden="true"></i>
									<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.label.issn"}</span>
								</div>
								{if $currentJournal && $currentJournal->getData('onlineIssn')}
									<p class="font-label text-label-md text-surface-white tabular-nums break-words">{translate key="plugins.themes.ayarrasuli.hero.metricIssnOnline"}: {$currentJournal->getData('onlineIssn')|escape}</p>
								{/if}
								{if $currentJournal && $currentJournal->getData('printIssn')}
									<p class="font-body text-body-sm text-gold-300/80 tabular-nums break-words">{translate key="plugins.themes.ayarrasuli.hero.metricIssnPrint"}: {$currentJournal->getData('printIssn')|escape}</p>
								{/if}
								{if !($currentJournal && ($currentJournal->getData('onlineIssn') || $currentJournal->getData('printIssn')))}
									<p class="font-body text-body-sm text-gold-300/80">—</p>
								{/if}
							</div>
							<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
								<div class="flex items-center gap-1.5 text-gold-400 mb-1">
									<i class="bx bx-link-alt" aria-hidden="true"></i>
									<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.hero.metricDoi"}</span>
								</div>
								<p class="font-label text-label-md text-surface-white break-words">{if $ayHeroDoi}{$ayHeroDoi|escape}{else}—{/if}</p>
								{if $currentJournal && $currentJournal->getLocalizedData('publisherInstitution')}
									<p class="font-body text-body-sm text-gold-300/80 break-words">{$currentJournal->getLocalizedData('publisherInstitution')|escape}</p>
								{/if}
							</div>
							<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
								<div class="flex items-center gap-1.5 text-gold-400 mb-1">
									<i class="bx bx-bar-chart-alt-2" aria-hidden="true"></i>
									<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.hero.metricIndexing"}</span>
								</div>
								<p class="font-label text-label-md text-surface-white break-words">{if $ayHeroIndexing}{$ayHeroIndexing|escape}{else}—{/if}</p>
							</div>
							<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
								<div class="flex items-center gap-1.5 text-gold-400 mb-1">
									<i class="bx bx-time-five" aria-hidden="true"></i>
									<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.hero.metricReview"}</span>
								</div>
								<p class="font-label text-label-md text-surface-white break-words">{if $ayHeroReviewTime}{$ayHeroReviewTime|escape}{else}—{/if}</p>
							</div>
						</div>
					{/if}
				</div>

				<div class="lg:col-span-4 flex flex-col items-center justify-center">
					<div class="relative p-4 sm:p-5 bg-maroon-900/60 backdrop-blur-sm border border-gold-500/25 rounded-md shadow-gold-glow w-full max-w-xs mx-auto">
						<span class="absolute top-0 left-0 w-5 h-5 border-t-2 border-l-2 border-gold-400 pointer-events-none" aria-hidden="true"></span>
						<span class="absolute top-0 right-0 w-5 h-5 border-t-2 border-r-2 border-gold-400 pointer-events-none" aria-hidden="true"></span>
						<span class="absolute bottom-0 left-0 w-5 h-5 border-b-2 border-l-2 border-gold-400 pointer-events-none" aria-hidden="true"></span>
						<span class="absolute bottom-0 right-0 w-5 h-5 border-b-2 border-r-2 border-gold-400 pointer-events-none" aria-hidden="true"></span>

						<div class="flex items-center justify-between gap-3 mb-3">
							<span class="font-label text-label-sm uppercase tracking-wider text-gold-300">{translate key="plugins.themes.ayarrasuli.hero.latestIssue"}</span>
							{if $issue}
								<span class="font-label text-label-sm text-gold-400 tabular-nums text-right">{$issue->getIssueIdentification()|escape}</span>
							{/if}
						</div>

						<div class="overflow-hidden rounded border border-gold-500/30 mb-4 bg-maroon-950/40 aspect-[3/4] flex items-center justify-center">
							{assign var=issueCover value=""}
							{if $issue}
								{assign var=issueCover value=$issue->getLocalizedCoverImageUrl()}
							{/if}
							{if $issueCover}
								<img src="{$issueCover|escape}" alt="{$issue->getLocalizedCoverImageAltText()|escape|default:$issue->getIssueIdentification()|escape}" class="w-full h-full object-cover">
							{else}
								<div class="w-full h-full flex flex-col items-center justify-center p-6 text-center bg-gradient-to-br from-maroon-900 to-maroon-950">
									<div class="w-14 h-14 rounded-full border border-gold-500/40 flex items-center justify-center mb-4 text-gold-400">
										<i class="bx bx-book-open text-2xl" aria-hidden="true"></i>
									</div>
									<p class="font-display text-lg font-bold text-glossy-gold leading-snug">{$currentJournal->getLocalizedName()|escape}</p>
									{if $issue}
										<p class="mt-2 text-xs text-gold-300/85">{$issue->getIssueIdentification()|escape}</p>
									{/if}
								</div>
							{/if}
						</div>

						{if $issue}
							<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}" class="btn-glossy-gold w-full inline-flex items-center justify-center gap-2 px-4 py-3 rounded min-h-[44px]">
								<i class="bx bx-book-open text-base" aria-hidden="true"></i>
								<span class="font-headline text-label-lg font-bold">{translate key="plugins.themes.ayarrasuli.hero.readCurrentIssue"}</span>
							</a>
						{else}
							<a href="{url page="issue" op="archive"}" class="btn-glossy-gold w-full inline-flex items-center justify-center gap-2 px-4 py-3 rounded min-h-[44px]">
								<i class="bx bx-archive text-base" aria-hidden="true"></i>
								<span class="font-headline text-label-lg font-bold">{translate key="navigation.archives"}</span>
							</a>
						{/if}
					</div>
				</div>
			</div>
		</div>
	</section>
{elseif $ayEnablePwa && $ayShowInstall}
	<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-4 sm:pt-6">
		<div class="ay-install-root-host"
			data-label="{translate key="plugins.themes.ayarrasuli.install.label"|escape}"
			data-label-short="{translate key="plugins.themes.ayarrasuli.install.labelShort"|escape}"
			data-label-installed="{translate key="plugins.themes.ayarrasuli.install.installed"|escape}"></div>
	</div>
{/if}
