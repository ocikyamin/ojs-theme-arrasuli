{**
 * plugins/themes/ayarrasuli/templates/frontend/components/header.tpl
 *}
{strip}
	{assign var="showingLogo" value=true}
	{if !$displayPageHeaderLogo}
		{assign var="showingLogo" value=false}
	{/if}
	{assign var=ayEnablePwa value=$activeTheme->getOption('enablePwa')}
	{assign var=ayShowInstall value=$activeTheme->getOption('showInstallButton')}
	{assign var=ayDefaultMode value=$activeTheme->getOption('defaultColorMode')}
	{if !$ayDefaultMode}{assign var=ayDefaultMode value='light'}{/if}
	{capture assign="ayHomeUrl"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
	{capture assign="ayPwaScope"}{if $currentContext}{$baseUrl}/index.php/{$currentContext->getPath()}/{else}{$baseUrl}/{/if}{/capture}
	{capture assign="ayPwaName"}{if $currentContext}{$currentContext->getLocalizedName()}{else}{$displayPageHeaderTitle|default:$siteTitle|default:$applicationName}{/if}{/capture}
	{capture assign="ayManifestUrl"}{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/manifest.php?start={$ayHomeUrl|escape:"url"}&scope={$ayPwaScope|escape:"url"}&name={$ayPwaName|escape:"url"}&short={$ayPwaName|truncate:24:""|escape:"url"}{/capture}
	{capture assign="aySwUrl"}{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/sw.php?scope={$ayPwaScope|escape:"url"}{/capture}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}" class="scroll-smooth">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}{if $showingLogo} has_site_logo{/if} bg-ivory-50 text-ink-900 dark:bg-maroon-950 dark:text-ivory-50 font-body antialiased" dir="{$currentLocaleLangDir|escape|default:"ltr"}">
<div class="pkp_structure_page min-h-screen flex flex-col" data-theme-root data-base-url="{$baseUrl|escape}" data-sw-url="{$aySwUrl|escape}" data-sw-scope="{$ayPwaScope|escape}">

	{assign var=ayHeaderImage value=""}
	{if $activeTheme->getOption('useHomepageImageAsHeader') && $currentContext}
		{assign var=ayHomepageImage value=$currentContext->getLocalizedData('homepageImage')}
		{if $ayHomepageImage && $ayHomepageImage.uploadName}
			{assign var=ayHeaderImage value=$ayHomepageImage.uploadName}
		{/if}
	{/if}
	{assign var=ayIsHomepage value=($requestedPage|default:'index' == 'index' && $requestedOp|default:'index' == 'index' && $currentContext)}
	{assign var=ayIsArticle value=($requestedPage|default:'' == 'article' && $requestedOp|default:'' == 'view' && isset($article) && $article && !$galley && $issue)}
	{assign var=ayHeaderOverlay value=($ayIsHomepage && !$ayHeaderImage)}
	<header class="pkp_structure_head ay-header relative z-30{if $ayHeaderOverlay} ay-header--overlay{/if}" role="banner"{if $ayHeaderOverlay} data-ay-header-overlay="1"{/if}>
		<a class="sr-only focus:not-sr-only focus:absolute focus:top-2 focus:left-2 focus:z-50 focus:bg-maroon-900 focus:text-gold-300 focus:px-4 focus:py-2 focus:rounded" href="#pkp_content_main">{translate key="navigation.skip.main"}</a>
		<a class="sr-only focus:not-sr-only focus:absolute focus:top-2 focus:left-44 focus:z-50 focus:bg-maroon-900 focus:text-gold-300 focus:px-4 focus:py-2 focus:rounded" href="#pkp_content_nav">{translate key="navigation.skip.nav"}</a>
		<a class="sr-only focus:not-sr-only focus:absolute focus:top-2 focus:left-80 focus:z-50 focus:bg-maroon-900 focus:text-gold-300 focus:px-4 focus:py-2 focus:rounded" href="#pkp_content_footer">{translate key="navigation.skip.footer"}</a>

		<div class="ay-topbar bg-maroon-950 text-gold-300 border-b border-gold-500/20">
			<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-2 flex flex-wrap items-center justify-between gap-3 text-xs sm:text-sm">
				{assign var=ayShowTopBarIdentity value=$activeTheme->getOption('showTopBarIssn')}
				{assign var=ayShowTopBarEmail value=$activeTheme->getOption('showTopBarEmail')}
				{assign var=ayPublisherInstitution value=""}
				{assign var=ayOnlineIssn value=""}
				{assign var=ayPrintIssn value=""}
				{assign var=ayIssnPlaceholder value=$activeTheme->getOption('issnPlaceholder')}
				{if !$ayIssnPlaceholder}{assign var=ayIssnPlaceholder value="xxxx-xxxx"}{/if}
				{if $currentContext}
					{assign var=ayPublisherInstitution value=$currentContext->getLocalizedData('publisherInstitution')}
					{assign var=ayOnlineIssn value=$currentContext->getData('onlineIssn')}
					{assign var=ayPrintIssn value=$currentContext->getData('printIssn')}
				{/if}
				<div class="flex flex-wrap items-center gap-x-3 sm:gap-x-4 gap-y-1 min-w-0">
					{if ($ayShowTopBarIdentity !== false)}
						{if $ayPublisherInstitution}
							<span class="hidden md:inline-flex items-center gap-1.5 min-w-0">
								<i class="bx bx-buildings text-gold-400" aria-hidden="true"></i>
								<span class="truncate">{$ayPublisherInstitution|escape}</span>
							</span>
						{/if}
						<span class="inline-flex items-center gap-1.5 min-w-0">
							<i class="bx bx-barcode text-gold-400" aria-hidden="true"></i>
							<span class="truncate">
								{if $ayOnlineIssn}E-ISSN: {$ayOnlineIssn|escape}{elseif $ayPrintIssn}P-ISSN: {$ayPrintIssn|escape}{else}E-ISSN: {$ayIssnPlaceholder|escape}{/if}{if $ayOnlineIssn && $ayPrintIssn}<span class="opacity-70"> / </span>P-ISSN: {$ayPrintIssn|escape}{/if}
							</span>
						</span>
					{/if}
					{if ($ayShowTopBarEmail !== false) && $currentContext && $currentContext->getData('contactEmail')}
						<a class="hidden md:inline-flex items-center gap-1.5 min-w-0 hover:text-gold-400 transition-colors" href="mailto:{$currentContext->getData('contactEmail')|escape}">
							<i class="bx bx-envelope" aria-hidden="true"></i>
							<span class="truncate">{$currentContext->getData('contactEmail')|escape}</span>
						</a>
					{/if}
				</div>
				<div class="flex items-center gap-2 sm:gap-3 ml-auto">
					{if $ayEnablePwa && $ayShowInstall}
						<div class="ay-install-root-host ay-install-root-host--topbar"
							data-compact="1"
							data-label="{translate key="plugins.themes.ayarrasuli.install.label"|escape}"
							data-label-short="{translate key="plugins.themes.ayarrasuli.install.labelShort"|escape}"
							data-label-installed="{translate key="plugins.themes.ayarrasuli.install.installed"|escape}"></div>
					{/if}
					{assign var=ayLocales value=$locales|default:[]}
					{if (!$ayLocales || $ayLocales|@count < 2) && isset($languageToggleLocales)}{assign var=ayLocales value=$languageToggleLocales}{/if}
					{if (!$ayLocales || $ayLocales|@count < 2) && isset($ayLocaleNames)}{assign var=ayLocales value=$ayLocaleNames}{/if}
					{if $ayLocales && $ayLocales|@count > 1}
						{assign var=ayCurrentLocaleFlag value=""}
						{if isset($ayLocaleFlags[$currentLocale])}{assign var=ayCurrentLocaleFlag value=$ayLocaleFlags[$currentLocale]}{/if}
						<details class="relative group">
							<summary class="list-none inline-flex items-center gap-1.5 px-2 py-1 rounded cursor-pointer hover:bg-white/5 focus:outline-none focus:ring-2 focus:ring-gold-500" aria-label="{translate key="common.language"}">
								{if $ayCurrentLocaleFlag}<span class="ay-lang-flag" aria-hidden="true">{$ayCurrentLocaleFlag}</span>{else}<i class="bx bx-globe" aria-hidden="true"></i>{/if}
								<span class="hidden sm:inline">{foreach from=$ayLocales item=localeName key=localeKey}{if $localeKey == $currentLocale}{$localeName|escape}{/if}{/foreach}</span>
								<i class="bx bx-chevron-down text-xs opacity-80" aria-hidden="true"></i>
							</summary>
							<ul class="absolute right-0 mt-2 min-w-[190px] bg-surface-white text-ink-900 dark:bg-maroon-900 dark:text-ivory-50 border border-border-subtle dark:border-gold-500/20 rounded-md shadow-card-royal py-1 z-50">
								{foreach from=$ayLocales item=localeName key=localeKey}
									<li>
										<a class="flex items-center gap-2.5 px-3 py-2 text-sm hover:bg-ivory-50 dark:hover:bg-maroon-800 focus:outline-none focus:ring-2 focus:ring-gold-500{if $localeKey == $currentLocale} font-semibold text-maroon-900 dark:text-gold-300{/if}" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="setLocale" path=$localeKey source=$smarty.server.REQUEST_URI}" hreflang="{$localeKey|replace:"_":"-"}"{if $localeKey == $currentLocale} aria-current="true"{/if}>
											<span class="ay-lang-flag" aria-hidden="true">{if isset($ayLocaleFlags[$localeKey])}{$ayLocaleFlags[$localeKey]}{else}🌐{/if}</span>
											<span class="truncate">{$localeName|escape}</span>
										</a>
									</li>
								{/foreach}
							</ul>
						</details>
					{/if}
					<button type="button" data-color-mode-toggle class="inline-flex items-center justify-center w-10 h-10 rounded hover:bg-white/5 focus:outline-none focus:ring-2 focus:ring-gold-500" aria-label="{translate key="plugins.themes.ayarrasuli.colorMode.toggle"}" aria-pressed="false">
						<i class="bx bx-moon text-lg" aria-hidden="true"></i>
					</button>
				</div>
			</div>
		</div>

		<div class="ay-mainbar text-ivory-50 sticky top-0 z-40 transition-[background-color,box-shadow,border-color] duration-300{if $ayHeaderOverlay} ay-mainbar--overlay bg-transparent border-b border-transparent{else} bg-maroon-900{/if}">
			<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
				{assign var=ayBrandTagline value=$activeTheme->getLocalizedOption('heroTagline')}
				{assign var=ayNavCtaLabel value=$activeTheme->getLocalizedOption('primaryCtaLabel')}
				{assign var=ayNavCtaUrl value=$activeTheme->getOption('primaryCtaUrl')}
				{capture assign="ayDefaultNavCtaUrl"}{url page="about" op="submissions"}{/capture}
				<div class="flex flex-wrap lg:flex-nowrap items-center justify-between gap-x-4 gap-y-0 min-h-[76px] py-3">
					<div class="pkp_site_name min-w-0 shrink max-w-[calc(100%-6rem)] lg:max-w-none">
						{if $displayPageHeaderLogo}
							<a href="{$ayHomeUrl}" class="is_img inline-flex items-center min-w-0">
								<img class="h-12 sm:h-14 w-auto max-w-full" src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}" {if $displayPageHeaderLogo.altText != ''}alt="{$displayPageHeaderLogo.altText|escape}"{else}alt="{$displayPageHeaderTitle|escape}"{/if} />
							</a>
						{else}
							<a href="{$ayHomeUrl}" class="is_text flex items-center gap-3 min-w-0 group">
								<span class="hidden sm:inline-flex w-10 h-10 rounded bg-maroon-950 border border-gold-500/50 items-center justify-center shadow-gold-glow shrink-0" aria-hidden="true">
									<svg class="w-6 h-6 text-gold-400" viewBox="0 0 32 32" fill="none">
										<rect x="6" y="6" width="20" height="20" stroke="currentColor" stroke-width="1.5"></rect>
										<rect x="6" y="6" width="20" height="20" transform="rotate(45 16 16)" stroke="currentColor" stroke-width="1.5"></rect>
										<circle cx="16" cy="16" r="3" fill="currentColor"></circle>
									</svg>
								</span>
								<span class="flex flex-col min-w-0">
									<span class="flex flex-wrap items-baseline gap-x-2 gap-y-0 min-w-0">
										<span class="font-display text-lg sm:text-xl font-extrabold tracking-tight text-surface-white truncate">{if $displayPageHeaderTitle}{$displayPageHeaderTitle|escape}{elseif $currentContext}{$currentContext->getLocalizedName()|escape}{else}{$siteTitle|escape}{/if}</span>
									</span>
									<span class="block text-[11px] sm:text-xs text-gold-300/90 truncate tracking-wide">
										{if $ayBrandTagline}{$ayBrandTagline|escape}{else}{translate key="plugins.themes.ayarrasuli.hero.defaultTagline"}{/if}
									</span>
								</span>
							</a>
						{/if}
					</div>

					<div class="flex items-center gap-2 sm:gap-3 shrink-0 lg:hidden ml-auto">
						{if $currentContext && $requestedPage !== 'search'}
							<a href="{url page="search"}" class="inline-flex items-center justify-center w-11 h-11 rounded hover:bg-white/5 focus:outline-none focus:ring-2 focus:ring-gold-500" aria-label="{translate key="common.search"}">
								<i class="bx bx-search text-xl" aria-hidden="true"></i>
							</a>
						{/if}
						<button type="button" data-mobile-nav-toggle class="inline-flex items-center justify-center w-11 h-11 rounded border border-gold-500/30 hover:bg-white/5 focus:outline-none focus:ring-2 focus:ring-gold-500" aria-expanded="false" aria-controls="siteNavPanel" aria-label="{translate key="plugins.themes.ayarrasuli.nav.menu"}">
							<i class="bx bx-menu text-2xl" aria-hidden="true"></i>
						</button>
					</div>

					<nav class="pkp_site_nav_menu order-3 lg:order-none w-full lg:w-auto lg:flex-1 lg:min-w-0" aria-label="{translate key="common.navigation.site"}">
						<a id="siteNav"></a>
						<div id="siteNavPanel" class="hidden lg:flex lg:items-center lg:justify-end lg:gap-4 xl:gap-6 w-full border-t border-gold-500/15 lg:border-t-0 mt-3 pt-3 lg:mt-0 lg:pt-0">
							<div class="pkp_navigation_primary_wrapper min-w-0 lg:flex lg:justify-end">
								{capture assign="primaryMenu"}
									{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary flex flex-col lg:flex-row lg:flex-wrap lg:items-center gap-1 lg:gap-x-1 xl:gap-x-2 lg:gap-y-0"}
								{/capture}
								{$primaryMenu}
							</div>
							<div class="mt-3 pt-3 border-t border-gold-500/15 lg:mt-0 lg:pt-0 lg:border-t-0 flex flex-col lg:flex-row lg:items-center gap-3 lg:gap-2 xl:gap-3 shrink-0 lg:pl-2 xl:pl-4 lg:border-l lg:border-gold-500/20">
								{if $isUserLoggedIn}
									<div class="pkp_navigation_user_wrapper relative" id="navigationUserWrapper">
										{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user flex flex-col lg:flex-row lg:items-center gap-1 lg:gap-2" liClass="profile"}
									</div>
								{/if}
								{if $currentContext && $requestedPage !== 'search'}
									<a href="{url page="search"}" class="hidden lg:inline-flex items-center justify-center w-11 h-11 rounded hover:bg-white/5 focus:outline-none focus:ring-2 focus:ring-gold-500 text-ivory-50/90 hover:text-gold-300" aria-label="{translate key="common.search"}">
										<i class="bx bx-search text-xl" aria-hidden="true"></i>
									</a>
								{/if}
								{if !$isUserLoggedIn}
									<a href="{url page="login"}" class="btn-glossy-gold inline-flex items-center justify-center gap-2 px-4 xl:px-5 py-2.5 rounded whitespace-nowrap min-h-[44px] w-full sm:w-auto">
										<i class="bx bx-log-in text-base" aria-hidden="true"></i>
										<span class="font-headline text-sm font-bold">{translate key="user.login"}</span>
									</a>
								{/if}
							</div>
						</div>
					</nav>
				</div>
			</div>
		</div>
	</header>

	{assign var=ayIsHomepage value=($requestedPage|default:'index' == 'index' && $requestedOp|default:'index' == 'index' && $currentContext)}
	{assign var=ayIsArticle value=($requestedPage|default:'' == 'article' && $requestedOp|default:'' == 'view' && isset($article) && $article && !$galley && $issue)}

	{if $ayHeaderImage && $ayIsHomepage}
		<div class="ay-homepage-header-image w-full overflow-hidden bg-maroon-950">
			<img class="w-full h-auto block max-h-[260px] sm:max-h-[360px] lg:max-h-[420px] object-cover" src="{$publicFilesDir}/{$ayHeaderImage|escape:"url"}" alt="{if $ayHomepageImage.altText}{$ayHomepageImage.altText|escape}{/if}">
		</div>
	{/if}
	{if $isFullWidth || $ayIsArticle}
		{assign var=hasSidebar value=0}
	{/if}
	<div class="pkp_structure_content flex-1 w-full{if $hasSidebar} has_sidebar{/if}">
		{if $ayIsHomepage}
			{call_hook name="Templates::Index::journal"}
			{include file="frontend/components/homepageHero.tpl"}
		{elseif $ayIsArticle}
			{include file="frontend/components/articleHero.tpl"}
		{/if}
		<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8{if $ayIsHomepage} pt-6 sm:pt-8 lg:pt-10 pb-6 sm:pb-8 lg:pb-10{elseif $ayIsArticle} pt-6 sm:pt-8 lg:pt-10 pb-8 sm:pb-10{else} py-6 sm:py-8 lg:py-10{/if}">
			<div class="{if $ayIsArticle}lg:block{else}lg:grid lg:grid-cols-12 lg:gap-8{/if}">
				<main class="pkp_structure_main {if $ayIsArticle}w-full min-w-0{else}lg:col-span-8 xl:col-span-9 min-w-0{/if}" role="main">
					<a id="pkp_content_main"></a>
