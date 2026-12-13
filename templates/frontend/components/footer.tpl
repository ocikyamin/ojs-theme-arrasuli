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
								{$sidebarCode}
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
		<div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-9">
			<div class="grid grid-cols-1 lg:grid-cols-12 gap-6 lg:gap-8 items-start">
				<div class="min-w-0 lg:col-span-7">
					<div class="flex flex-col items-start gap-2">
						{if $displayPageHeaderLogo}
							<img class="h-10 w-auto shrink-0" src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" alt="{$displayPageHeaderTitle|escape}" />
						{/if}
						<div class="min-w-0">
							<p class="font-display text-base sm:text-lg font-extrabold text-glossy-gold leading-tight">
								{if $currentContext}{$currentContext->getLocalizedName()|escape}{else}{$siteTitle|escape}{/if}
							</p>
							<p class="text-xs sm:text-sm text-gold-300/90 mt-0.5">{translate key="plugins.themes.ayarrasuli.hero.defaultTagline"}</p>
						</div>
					</div>
				</div>

				<div class="min-w-0 lg:col-span-5">
					<h2 class="font-display text-sm font-bold text-gold-300 mb-3">{translate key="plugins.themes.ayarrasuli.footer.contact"}</h2>
					<ul class="space-y-2 text-sm text-ivory-50/85">
						{assign var=ayFooterAddress value=$activeTheme->getLocalizedOption('footerAddress')}
						{assign var=ayFooterEmail value=$activeTheme->getOption('footerEmail')}
						{assign var=ayFooterPhone value=$activeTheme->getOption('footerPhone')}
						{if $ayFooterAddress}
							<li class="flex items-start gap-2.5"><i class="bx bx-map text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><span class="leading-relaxed">{$ayFooterAddress|escape|nl2br}</span></li>
						{elseif $currentContext && $currentContext->getData('mailingAddress')}
							<li class="flex items-start gap-2.5"><i class="bx bx-map text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><span class="leading-relaxed">{$currentContext->getData('mailingAddress')|strip_unsafe_html|nl2br}</span></li>
						{/if}
						{if $ayFooterEmail}
							<li class="flex items-start gap-2.5"><i class="bx bx-envelope text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><a class="hover:text-gold-300 break-all leading-relaxed" href="mailto:{$ayFooterEmail|escape}">{$ayFooterEmail|escape}</a></li>
						{elseif $currentContext && $currentContext->getData('contactEmail')}
							<li class="flex items-start gap-2.5"><i class="bx bx-envelope text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><a class="hover:text-gold-300 break-all leading-relaxed" href="mailto:{$currentContext->getData('contactEmail')|escape}">{$currentContext->getData('contactEmail')|escape}</a></li>
						{/if}
						{if $ayFooterPhone}
							<li class="flex items-start gap-2.5"><i class="bx bx-phone text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><span class="leading-relaxed">{$ayFooterPhone|escape}</span></li>
						{elseif $currentContext && $currentContext->getData('contactPhone')}
							<li class="flex items-start gap-2.5"><i class="bx bx-phone text-gold-400 mt-0.5 shrink-0" aria-hidden="true"></i><span class="leading-relaxed">{$currentContext->getData('contactPhone')|escape}</span></li>
						{/if}
					</ul>
				</div>
			</div>

			<div class="mt-5 pt-4 border-t border-gold-500/20 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 text-xs sm:text-sm text-ivory-50/65">
				<p>&copy; {$smarty.now|date_format:"Y"}. {translate key="plugins.themes.ayarrasuli.footer.copyright"}</p>
				<div class="flex flex-wrap items-center gap-x-4 gap-y-2 sm:justify-end">
					{assign var=ayFooterNote value=$activeTheme->getLocalizedOption('footerNote')}
					{if $ayFooterNote}<p>{$ayFooterNote|escape}</p>{/if}
					<a class="pkp_brand_footer inline-flex items-center gap-2 text-ivory-50/60 hover:text-gold-300 shrink-0" href="{url page="about" op="aboutThisPublishingSystem"}" aria-label="{translate key="about.aboutThisPublishingSystem"}" title="{translate key="about.aboutThisPublishingSystem"}">
						<img class="h-6 w-auto opacity-80" alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}">
					</a>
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
<script type="application/json" id="ayarrasuli-config">
{
	"baseUrl": {$baseUrl|json_encode},
	"defaultColorMode": {$ayDefaultMode|json_encode},
	"enablePwa": {if $ayEnablePwa}true{else}false{/if},
	"showInstallButton": {if $ayShowInstall}true{else}false{/if},
	"swUrl": {$aySwUrl|json_encode},
	"manifestUrl": {$ayManifestUrl|json_encode},
	"pwaScope": {$ayPwaScope|json_encode}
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
