{**
 * plugins/themes/ayarrasuli/templates/frontend/components/footer.tpl
 *}
				</main>

				{if !isset($ayIsArticle)}
					{assign var=ayIsArticle value=($requestedPage|default:'' == 'article' && $requestedOp|default:'' == 'view' && isset($article) && $article && empty($galley) && isset($issue) && $issue)}
				{/if}
				{if empty($isFullWidth) && !$ayIsArticle}
					{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
					{if $sidebarCode}
						<aside class="pkp_structure_sidebar left lg:col-span-4 xl:col-span-3 mt-8 lg:mt-0 min-w-0" role="complementary" aria-label="{translate key="common.navigation.sidebar"}">
							<div class="space-y-6">
								{include file="frontend/components/sidebar.tpl" sidebarCode=$sidebarCode}
							</div>
						</aside>
					{else}
						<aside class="pkp_structure_sidebar left lg:col-span-4 xl:col-span-3 mt-8 lg:mt-0 min-w-0" role="complementary" aria-label="{translate key="common.navigation.sidebar"}">
							<div class="space-y-6">
								{include file="frontend/components/sidebar.tpl" sidebarCode=""}
							</div>
						</aside>
					{/if}
				{/if}
			</div>
		</div>
	</div><!-- pkp_structure_content -->

	<footer class="pkp_structure_footer_wrapper relative overflow-hidden bg-maroon-950 text-ivory-50 mt-auto" role="contentinfo">
		<a id="pkp_content_footer"></a>
		<!-- Thin Glowing Gold Gradient Top Border -->
		<div class="h-1 w-full bg-gradient-to-r from-maroon-900 via-gold-400 to-maroon-900 shadow-gold-glow" aria-hidden="true"></div>
		<div class="absolute inset-0 pointer-events-none hero-radial-mask" aria-hidden="true">
			<svg class="absolute inset-0 w-full h-full" xmlns="http://www.w3.org/2000/svg">
				<defs>
					<pattern id="ay-footer-rub-el-hizb-grid" width="96" height="96" patternUnits="userSpaceOnUse">
						<rect x="24" y="24" width="48" height="48" fill="none" stroke="#D4AF37" stroke-opacity="0.14" stroke-width="1"></rect>
						<rect x="24" y="24" width="48" height="48" transform="rotate(45 48 48)" fill="none" stroke="#D4AF37" stroke-opacity="0.14" stroke-width="1"></rect>
						<circle cx="48" cy="48" r="10" fill="none" stroke="#D4AF37" stroke-opacity="0.10" stroke-width="0.75"></circle>
						<path d="M0 48 H16 M80 48 H96 M48 0 V16 M48 80 V96" stroke="#D4AF37" stroke-opacity="0.09" stroke-width="0.75"></path>
					</pattern>
				</defs>
				<rect width="100%" height="100%" fill="url(#ay-footer-rub-el-hizb-grid)"></rect>
			</svg>
		</div>
		<div class="absolute -bottom-20 -right-16 w-64 h-64 rounded-full bg-gold-500/10 blur-3xl pointer-events-none" aria-hidden="true"></div>
		<div class="absolute top-0 left-10 w-40 h-40 rounded-full bg-gold-400/5 blur-2xl pointer-events-none" aria-hidden="true"></div>
		{assign var=ayMailingAddress value=""}
		{assign var=ayContactName value=""}
		{assign var=ayContactAffiliation value=""}
		{assign var=ayContactEmail value=""}
		{assign var=ayContactPhone value=""}
		{assign var=aySupportName value=""}
		{assign var=aySupportEmail value=""}
		{assign var=ayFooterMapEmbed value=$activeTheme->getOption('footerMapEmbed')}
		{assign var=ayFooterHyperlinks value=$activeTheme->getFooterHyperlinks()}
		{assign var=ayInfoReader value=""}
		{assign var=ayInfoAuthors value=""}
		{assign var=ayInfoLibrarians value=""}
		{if $currentContext}
			{assign var=ayMailingAddress value=$currentContext->getData('mailingAddress')}
			{assign var=ayContactName value=$currentContext->getData('contactName')}
			{assign var=ayContactAffiliation value=$currentContext->getLocalizedData('contactAffiliation')}
			{assign var=ayContactEmail value=$currentContext->getData('contactEmail')}
			{assign var=ayContactPhone value=$currentContext->getData('contactPhone')}
			{assign var=aySupportName value=$currentContext->getData('supportName')}
			{assign var=aySupportEmail value=$currentContext->getData('supportEmail')}
			{assign var=ayInfoReader value=$currentContext->getLocalizedData('readerInformation')}
			{assign var=ayInfoAuthors value=$currentContext->getLocalizedData('authorInformation')}
			{assign var=ayInfoLibrarians value=$currentContext->getLocalizedData('librarianInformation')}
		{/if}
		{assign var=ayInfoReaderText value=$ayInfoReader|strip_tags|trim}
		{assign var=ayInfoAuthorsText value=$ayInfoAuthors|strip_tags|trim}
		{assign var=ayInfoLibrariansText value=$ayInfoLibrarians|strip_tags|trim}
		<div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">
			<div class="flex flex-col sm:grid sm:grid-cols-2 lg:flex lg:flex-row gap-6 lg:gap-8 items-start">
				<div class="min-w-0 lg:flex-[1.1]">
					<div class="flex flex-col items-start gap-2">
						{if $displayPageHeaderLogo}
							<img class="h-10 w-auto shrink-0" src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" alt="{$displayPageHeaderTitle|escape}" />
						{/if}
						<div class="min-w-0">
							<p class="font-display text-base sm:text-lg font-extrabold text-glossy-gold leading-tight">
								{if $currentContext}{$currentContext->getLocalizedName()|escape}{else}{$siteTitle|escape}{/if}
							</p>
						</div>
					</div>
					{assign var=ayPublisherName value=""}
					{assign var=ayOnlineIssn value=""}
					{assign var=ayPrintIssn value=""}
					{assign var=ayIssnPlaceholder value=$activeTheme->getOption('issnPlaceholder')}
					{if !$ayIssnPlaceholder}{assign var=ayIssnPlaceholder value="xxxx-xxxx"}{/if}
					{if $currentContext}
						{assign var=ayPublisherName value=$currentContext->getLocalizedData('publisherInstitution')}
						{assign var=ayOnlineIssn value=$currentContext->getData('onlineIssn')}
						{assign var=ayPrintIssn value=$currentContext->getData('printIssn')}
					{/if}
					<ul class="mt-4 space-y-2 text-sm text-ivory-50/85">
						{if $ayPublisherName}
							<li class="flex items-start gap-2.5"><i class="bx bx-buildings text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><span class="leading-relaxed"><span class="font-semibold text-ivory-50">{translate key="plugins.themes.ayarrasuli.footer.publisher"}:</span> {$ayPublisherName|escape}</span></li>
						{/if}
						<li class="flex items-start gap-2.5"><i class="bx bx-barcode text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><span class="leading-relaxed">{if $ayOnlineIssn}E-ISSN: {$ayOnlineIssn|escape}{elseif $ayPrintIssn}P-ISSN: {$ayPrintIssn|escape}{else}E-ISSN: {$ayIssnPlaceholder|escape}{/if}{if $ayOnlineIssn && $ayPrintIssn} <span class="opacity-60">|</span> P-ISSN: {$ayPrintIssn|escape}{/if}</span></li>
					</ul>
				</div>

				<div class="min-w-0 lg:flex-[1.35]">
					<h2 class="ay-footer-title font-display text-sm font-bold text-gold-300 mb-3 pb-2 border-b border-gold-500/50 -mx-4 px-4 sm:mx-0 sm:px-0">{translate key="plugins.themes.ayarrasuli.footer.contactInfo"}</h2>
					<div class="space-y-5">
						{if $ayContactName || $ayContactAffiliation || $ayContactEmail || $ayContactPhone}
							<div class="min-w-0">
								<h3 class="font-display text-xs font-semibold text-gold-300/90 mb-2">{translate key="about.contact.principalContact"}</h3>
								<ul class="space-y-1 text-sm text-ivory-50/85">
									{if $ayContactName || $ayContactPhone}
										<li class="leading-relaxed"><span class="font-semibold text-ivory-50">{$ayContactName|escape}</span>{if $ayContactPhone} <span>({$ayContactPhone|escape})</span>{/if}</li>
									{/if}
									{if $ayContactEmail}
										<li class="leading-relaxed"><a class="hover:text-gold-300 break-all" href="mailto:{$ayContactEmail|escape}">{$ayContactEmail|escape}</a></li>
									{/if}
								</ul>
							</div>
						{/if}
						{if $aySupportName || $aySupportEmail}
							<div class="min-w-0">
								<h3 class="font-display text-xs font-semibold text-gold-300/90 mb-2">{translate key="about.contact.supportContact"}</h3>
								<ul class="space-y-1 text-sm text-ivory-50/85">
									{if $aySupportName}
										<li class="leading-relaxed"><span class="font-semibold text-ivory-50">{$aySupportName|escape}</span></li>
									{/if}
									{if $aySupportEmail}
										<li class="leading-relaxed"><a class="hover:text-gold-300 break-all" href="mailto:{$aySupportEmail|escape}">{$aySupportEmail|escape}</a></li>
									{/if}
								</ul>
							</div>
						{/if}
					</div>
				</div>

				{capture assign="ayQuickLinksMenu"}
					{load_menu name="arrasuliQuickLinks" id="arrasuliQuickLinks" ulClass="ay-footer-menu-list space-y-2 text-sm text-ivory-50/85"}
				{/capture}
				{if $ayQuickLinksMenu|trim}
				<div class="min-w-0 lg:flex-1">
					<h2 class="ay-footer-title font-display text-sm font-bold text-gold-300 mb-3 pb-2 border-b border-gold-500/50 -mx-4 px-4 sm:mx-0 sm:px-0">{translate key="plugins.themes.ayarrasuli.footer.quickLinks"}</h2>
					<nav aria-label="{translate key="plugins.themes.ayarrasuli.footer.quickLinks"}">
						{$ayQuickLinksMenu}
					</nav>
				</div>
				{/if}

				{if $ayInfoReaderText != '' || $ayInfoAuthorsText != '' || $ayInfoLibrariansText != ''}
				<div class="min-w-0 lg:flex-1">
					<h2 class="ay-footer-title font-display text-sm font-bold text-gold-300 mb-3 pb-2 border-b border-gold-500/50 -mx-4 px-4 sm:mx-0 sm:px-0">{translate key="plugins.themes.ayarrasuli.footer.information"}</h2>
					<ul class="ay-footer-menu-list space-y-2 text-sm text-ivory-50/85">
						{if $ayInfoReaderText != ''}
							<li><a class="hover:text-gold-300" href="{url page="information" op="readers"}">{translate key="navigation.infoForReaders"}</a></li>
						{/if}
						{if $ayInfoAuthorsText != ''}
							<li><a class="hover:text-gold-300" href="{url page="information" op="authors"}">{translate key="navigation.infoForAuthors"}</a></li>
						{/if}
						{if $ayInfoLibrariansText != ''}
							<li><a class="hover:text-gold-300" href="{url page="information" op="librarians"}">{translate key="navigation.infoForLibrarians"}</a></li>
						{/if}
					</ul>
				</div>
				{/if}

				{if $ayFooterHyperlinks|@count > 0}
				<div class="min-w-0 lg:flex-1">
					<h2 class="ay-footer-title font-display text-sm font-bold text-gold-300 mb-3 pb-2 border-b border-gold-500/50 -mx-4 px-4 sm:mx-0 sm:px-0">{translate key="plugins.themes.ayarrasuli.footer.hyperlinks"}</h2>
					<ul class="ay-footer-menu-list space-y-2 text-sm text-ivory-50/85">
						{foreach from=$ayFooterHyperlinks item=ayHyperlink}
							<li><a class="hover:text-gold-300 break-words" href="{$ayHyperlink.url|escape}" target="_blank" rel="noopener noreferrer">{$ayHyperlink.label|escape}</a></li>
						{/foreach}
					</ul>
				</div>
				{/if}

			</div>

			{if $ayMailingAddress}
				<div class="mt-6 sm:mt-8">
					<h2 class="ay-footer-title font-display text-sm font-bold text-gold-300 mb-3 pb-2 border-b border-gold-500/50 -mx-4 px-4 sm:mx-0 sm:px-0">{translate key="plugins.themes.ayarrasuli.footer.address"}</h2>
					<div class="flex items-start gap-2.5 text-sm text-ivory-50/85">
						<i class="bx bx-map text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i>
						<span class="leading-relaxed">{$ayMailingAddress|strip_unsafe_html|nl2br}</span>
					</div>
				</div>
			{/if}

			{assign var=ayFooterMapEmbedRaw value=$ayFooterMapEmbed|trim}
			{if $ayFooterMapEmbedRaw}
				{assign var=ayFooterMapLower value=$ayFooterMapEmbedRaw|lower}
				<div class="ay-footer-map mt-4 sm:mt-5 w-full">
					{if $ayFooterMapLower|strstr:'<iframe'}
						{$ayFooterMapEmbedRaw}
					{elseif $ayFooterMapLower|strstr:'https://' || $ayFooterMapLower|strstr:'http://'}
						<iframe class="block w-full h-64 sm:h-80 md:h-96 border-0 rounded-lg" src="{$ayFooterMapEmbedRaw|escape}" loading="lazy" referrerpolicy="no-referrer-when-downgrade" allowfullscreen title="{translate key="plugins.themes.ayarrasuli.footer.mapTitle"}"></iframe>
					{/if}
				</div>
			{/if}

			<div class="mt-4 pt-3 border-t border-gold-500/20 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 text-xs sm:text-sm text-ivory-50/65">
				<p>&copy; {$smarty.now|date_format:"Y"}. {translate key="plugins.themes.ayarrasuli.footer.copyright"}</p>
				<div class="flex flex-wrap items-center gap-x-4 gap-y-2 sm:justify-end">
					{assign var=ayFooterNote value=$activeTheme->getLocalizedOption('footerNote')}
					{if $ayFooterNote}<p>{$ayFooterNote|escape}</p>{/if}
					{capture assign="ayFooterMenu"}
						{load_menu name="arrasuliFooter" id="arrasuliFooter" ulClass="ay-footer-menu-list ay-footer-menu-list--inline flex flex-wrap items-center gap-x-4 gap-y-1"}
					{/capture}
					{if $ayFooterMenu|trim}
						<nav aria-label="{translate key="plugins.themes.ayarrasuli.footer.links"}">{$ayFooterMenu}</nav>
					{/if}
					<div class="inline-flex items-center gap-2 bg-white rounded-md px-2.5 py-1.5 shadow-sm shrink-0">
						<a class="pkp_brand_footer inline-flex items-center shrink-0" href="{url page="about" op="aboutThisPublishingSystem"}" aria-label="{translate key="about.aboutThisPublishingSystem"}" title="{translate key="about.aboutThisPublishingSystem"}">
							<img class="h-6 w-auto" alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}">
						</a>
						<a class="inline-flex items-center shrink-0 text-ink-900 hover:text-maroon-900" href="https://github.com/ocikyamin/ojs-theme-arrasuli" target="_blank" rel="noopener noreferrer" aria-label="GitHub" title="GitHub">
							<i class="bx bxl-github text-2xl leading-none" aria-hidden="true"></i>
						</a>
					</div>
				</div>
			</div>
		</div>
	</footer>

</div><!-- pkp_structure_page -->

{* Theme config for JS (no hardcoded UI text; labels from locale/options) *}
{assign var=ayDefaultMode value=$activeTheme->getOption('defaultColorMode')}
{if !$ayDefaultMode}{assign var=ayDefaultMode value='light'}{/if}
{assign var=ayEnablePwa value=$activeTheme->getOption('enablePwa')}
{assign var=ayShowInstall value=$activeTheme->getOption('showInstallButton')}
{capture assign="ayHomeUrl"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
{capture assign="ayPwaScope"}{if $currentContext}{$baseUrl}/index.php/{$currentContext->getPath()}/{else}{$baseUrl}/{/if}{/capture}
{capture assign="ayPwaName"}{if $currentContext}{$currentContext->getLocalizedName()}{else}{$displayPageHeaderTitle|default:$siteTitle|default:$applicationName}{/if}{/capture}
{capture assign="ayManifestUrl"}{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/manifest.php?start={$ayHomeUrl|escape:"url"}&scope={$ayPwaScope|escape:"url"}&name={$ayPwaName|escape:"url"}&short={$ayPwaName|truncate:24:""|escape:"url"}{/capture}
{capture assign="aySwUrl"}{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/sw.php?scope={$ayPwaScope|escape:"url"}{/capture}
{capture assign="ayI18nCiteTitle"}{translate key="plugins.themes.ayarrasuli.article.cite"}{/capture}
{capture assign="ayI18nClose"}{translate key="common.close"}{/capture}
{capture assign="ayI18nCopy"}{translate key="plugins.themes.ayarrasuli.article.copyCitation"}{/capture}
{capture assign="ayI18nCopied"}{translate key="plugins.themes.ayarrasuli.article.copied"}{/capture}
{capture assign="ayI18nInstallTitle"}{translate key="plugins.themes.ayarrasuli.install.helpTitle"}{/capture}
{capture assign="ayI18nInstallHelp"}{translate key="plugins.themes.ayarrasuli.install.helpGeneric"}{/capture}
{capture assign="ayI18nInstallHelpIos"}{translate key="plugins.themes.ayarrasuli.install.helpIos"}{/capture}
{capture assign="ayI18nInstallHelpAndroid"}{translate key="plugins.themes.ayarrasuli.install.helpAndroid"}{/capture}
{capture assign="ayI18nInstallUnavailable"}{translate key="plugins.themes.ayarrasuli.install.unavailable"}{/capture}
<script type="application/json" id="ayarrasuli-config">
{
	"baseUrl": {$baseUrl|json_encode},
	"defaultColorMode": {$ayDefaultMode|json_encode},
	"enablePwa": {if $ayEnablePwa}true{else}false{/if},
	"showInstallButton": {if $ayShowInstall}true{else}false{/if},
	"swUrl": {$aySwUrl|json_encode},
	"manifestUrl": {$ayManifestUrl|json_encode},
	"pwaScope": {$ayPwaScope|json_encode},
	"i18n": {
		"citeTitle": {$ayI18nCiteTitle|json_encode},
		"close": {$ayI18nClose|json_encode},
		"copy": {$ayI18nCopy|json_encode},
		"copied": {$ayI18nCopied|json_encode},
		"installTitle": {$ayI18nInstallTitle|json_encode},
		"installHelp": {$ayI18nInstallHelp|json_encode},
		"installHelpIos": {$ayI18nInstallHelpIos|json_encode},
		"installHelpAndroid": {$ayI18nInstallHelpAndroid|json_encode},
		"installUnavailable": {$ayI18nInstallUnavailable|json_encode}
	}
}
</script>

{load_script context="frontend"}

{* Global cite modal for article cards (hidden until used) *}
{if !isset($ayIsArticle) || !$ayIsArticle}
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
{/if}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
