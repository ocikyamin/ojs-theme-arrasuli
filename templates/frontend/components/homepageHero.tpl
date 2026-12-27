{**
 * plugins/themes/ayarrasuli/templates/frontend/components/homepageHero.tpl
 *}
{assign var=ayShowHero value=$activeTheme->getOption('showHero')}
{assign var=ayHeroTagline value=$activeTheme->getLocalizedOption('heroTagline')}
{assign var=ayHeroTitle value=$activeTheme->getLocalizedOption('heroTitle')}
{assign var=ayHeroSubtitle value=$activeTheme->getLocalizedOption('heroSubtitle')}
{assign var=ayHeroBadge value=$activeTheme->getLocalizedOption('heroBadgeLabel')}
{assign var=ayShowHeroSearch value=$activeTheme->getOption('showHeroSearch')}
{assign var=ayShowHeroMetrics value=$activeTheme->getOption('showHeroMetrics')}
{assign var=ayHeroDoi value=$activeTheme->getOption('heroDoiPrefix')}
{assign var=ayHeroIndexing value=$activeTheme->getLocalizedOption('heroIndexing')}
{assign var=ayHeroReviewTime value=$activeTheme->getLocalizedOption('heroReviewTime')}
{assign var=ayPrimaryCtaLabel value=$activeTheme->getLocalizedOption('primaryCtaLabel')}
{assign var=ayPrimaryCtaUrl value=$activeTheme->getOption('primaryCtaUrl')}
{assign var=aySecondaryCtaLabel value=$activeTheme->getLocalizedOption('secondaryCtaLabel')}
{assign var=aySecondaryCtaUrl value=$activeTheme->getOption('secondaryCtaUrl')}

{if $ayShowHero}
	<section class="ay-hero relative overflow-hidden bg-gradient-to-br from-maroon-900 via-maroon-950 to-maroon-950 text-surface-white{if !$ayHeaderImage} ay-hero--overlay{/if}" aria-label="{translate key="plugins.themes.ayarrasuli.hero.ariaLabel"}">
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

		<div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-12 sm:pt-16 lg:pt-20 pb-10 sm:pb-14 lg:pb-16{if !$ayHeaderImage} ay-hero-inner--overlay{/if}">
			<div class="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-10 items-start">
					<div class="relative z-[2] lg:col-span-8 flex flex-col items-start gap-5 sm:gap-6 min-w-0">
						{if $ayHeroBadge}
							<div class="inline-flex items-center gap-2 px-3 sm:px-4 py-1.5 rounded-full bg-maroon-900/80 border border-gold-500/50 text-gold-300 max-w-full">
								<i class="bx bxs-award text-gold-400 shrink-0" aria-hidden="true"></i>
								<span class="font-label text-label-sm tracking-widest uppercase truncate">{$ayHeroBadge|escape}</span>
							</div>
						{/if}

						{if $ayHeroTitle || $ayHeroTagline || $ayHeroSubtitle}
							<div class="flex flex-col gap-3 w-full min-w-0">
								{if $ayHeroTitle}
									<div class="flex flex-wrap items-center gap-x-4 gap-y-2 min-w-0">
										<h1 class="font-display text-display-lg-mobile md:text-display-lg text-glossy-gold tracking-tight break-words">
											{$ayHeroTitle|escape}
										</h1>
									</div>
								{/if}
								{if $ayHeroTagline}
									<p class="font-headline text-headline-md text-ivory-50">
										{$ayHeroTagline|escape}
									</p>
								{/if}
								{if $ayHeroSubtitle}
									<div class="font-body text-body-lg text-gold-300/85 max-w-2xl text-pretty">
										<p>{$ayHeroSubtitle|escape|nl2br}</p>
									</div>
								{/if}
							</div>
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
					</div>

					{if $ayShowHeroMetrics}
						<div class="w-full grid grid-cols-1 sm:grid-cols-2 gap-3 sm:gap-4 pt-1">
							<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
								<div class="flex items-center gap-1.5 text-gold-400 mb-1">
									<i class="bx bx-barcode" aria-hidden="true"></i>
									<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.label.issn"}</span>
								</div>
								{assign var=ayIssnPlaceholder value=$activeTheme->getOption('issnPlaceholder')}
								{if !$ayIssnPlaceholder}{assign var=ayIssnPlaceholder value="xxxx-xxxx"}{/if}
								{if $currentJournal && $currentJournal->getData('onlineIssn')}
									<p class="font-label text-label-md text-surface-white tabular-nums break-words">{translate key="plugins.themes.ayarrasuli.hero.metricIssnOnline"}: {$currentJournal->getData('onlineIssn')|escape}</p>
								{/if}
								{if $currentJournal && $currentJournal->getData('printIssn')}
									<p class="font-body text-body-sm text-gold-300/80 tabular-nums break-words">{translate key="plugins.themes.ayarrasuli.hero.metricIssnPrint"}: {$currentJournal->getData('printIssn')|escape}</p>
								{/if}
								{if !($currentJournal && ($currentJournal->getData('onlineIssn') || $currentJournal->getData('printIssn')))}
									<p class="font-label text-label-md text-surface-white tabular-nums break-words">{translate key="plugins.themes.ayarrasuli.hero.metricIssnOnline"}: {$ayIssnPlaceholder|escape}</p>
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
							{if $ayHeroIndexing}
								<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
									<div class="flex items-center gap-1.5 text-gold-400 mb-1">
										<i class="bx bx-list-check" aria-hidden="true"></i>
										<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.hero.metricIndexing"}</span>
									</div>
									<p class="font-label text-label-md text-surface-white break-words">{$ayHeroIndexing|escape}</p>
								</div>
							{/if}
							{if $ayHeroReviewTime}
								<div class="bg-surface-white/5 backdrop-blur-sm border border-gold-500/30 rounded-md p-3 sm:p-4 min-w-0">
									<div class="flex items-center gap-1.5 text-gold-400 mb-1">
										<i class="bx bx-time-five" aria-hidden="true"></i>
										<span class="font-label text-label-sm uppercase tracking-wider">{translate key="plugins.themes.ayarrasuli.hero.metricReviewTime"}</span>
									</div>
									<p class="font-label text-label-md text-surface-white break-words">{$ayHeroReviewTime|escape}</p>
								</div>
							{/if}
						</div>
					{/if}

					{if $ayShowHeroSearch}
						<div class="w-full">
							<form class="ay-hero-search w-full" role="search" method="get" action="{url page="search" op="search"}">
								<div class="flex items-center w-full min-h-[60px] sm:min-h-[68px] bg-white border border-gold-500/25 rounded-full px-3 sm:px-4 py-2 shadow-[0_10px_30px_-10px_rgba(61,10,20,0.35)] focus-within:border-gold-500/60 focus-within:shadow-[0_12px_34px_-10px_rgba(61,10,20,0.38),0_0_0_4px_rgba(212,175,55,0.14)] transition-all duration-200">
									<label for="ay-hero-search-input" class="sr-only">{translate key="common.search"}</label>
									<i class="bx bx-search-alt text-maroon-900 text-2xl ml-2 sm:ml-3 mr-2 sm:mr-3 shrink-0" aria-hidden="true"></i>
									<input id="ay-hero-search-input" name="query" value="{$searchQuery|default:""|escape}" type="search" aria-label="{translate key="common.search"}" placeholder="{translate key="plugins.themes.ayarrasuli.hero.searchPlaceholder"}" class="w-full bg-transparent border-0 text-maroon-900 placeholder-maroon-900/60 font-body text-base sm:text-lg focus:ring-0 focus:outline-none focus-visible:outline-none outline-none min-w-0 px-0 py-3 appearance-none shadow-none">
									<button type="submit" class="btn-glossy-gold inline-flex items-center justify-center px-6 sm:px-8 py-3 rounded-full font-headline text-sm sm:text-base font-bold shrink-0 min-h-[48px]">
										<span>{translate key="plugins.themes.ayarrasuli.hero.searchButton"}</span>
									</button>
								</div>
							</form>
						</div>
					{/if}
				</div>

				<div class="relative z-[2] lg:col-span-4 flex flex-col items-center justify-center">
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

		<div class="pointer-events-none relative z-0 -mt-28 sm:-mt-36 lg:-mt-48 h-28 sm:h-36 lg:h-44" aria-hidden="true">
			<svg class="block w-full h-full" viewBox="0 0 1440 220" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
				<defs>
					<linearGradient id="ay-hero-wave-gold" x1="0" y1="0" x2="0" y2="1">
						<stop offset="0%" stop-color="#F3E5AB" stop-opacity="0.70"></stop>
						<stop offset="55%" stop-color="#D4AF37" stop-opacity="0.90"></stop>
						<stop offset="100%" stop-color="#AA820A" stop-opacity="0.95"></stop>
					</linearGradient>
				</defs>
				<path fill="#D4AF37" fill-opacity="0.18" d="M0,90 C180,-10 380,150 640,70 C900,-10 1100,160 1440,60 L1440,220 L0,220 Z"></path>
				<path fill="#5A101E" fill-opacity="0.55" d="M0,140 C220,50 460,205 740,115 C1020,30 1220,195 1440,105 L1440,220 L0,220 Z"></path>
				<path fill="url(#ay-hero-wave-gold)" d="M0,175 C260,105 520,225 800,155 C1080,90 1280,215 1440,140 L1440,220 L0,220 Z"></path>
				<path class="fill-ivory-50 dark:fill-maroon-950" d="M0,205 C280,155 580,230 860,185 C1140,145 1330,215 1440,180 L1440,220 L0,220 Z"></path>
			</svg>
		</div>
	</section>
{/if}
