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

	<footer class="pkp_structure_footer_wrapper relative overflow-hidden bg-maroon-950 text-ivory-50 border-t border-gold-500/30 mt-auto" role="contentinfo">
		<a id="pkp_content_footer"></a>
		<div class="absolute inset-0 opacity-[0.08] pointer-events-none" style="background-image:url('{$baseUrl}/plugins/themes/ayarrasuli/resources/images/rub-el-hizb-pattern.svg');background-size:180px 180px;background-position:center;" aria-hidden="true"></div>
		<div class="absolute top-0 left-0 right-0 h-px bg-gradient-to-r from-transparent via-gold-500/70 to-transparent" aria-hidden="true"></div>
		<div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 sm:py-12">
			<div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-4 gap-8 lg:gap-10">
				<div class="min-w-0">
					<div class="flex items-center gap-3 mb-4">
						{if $displayPageHeaderLogo}
							<img class="h-12 w-auto" src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" alt="{$displayPageHeaderTitle|escape}" />
						{/if}
						<div class="min-w-0">
							<p class="font-display text-lg font-extrabold text-glossy-gold leading-tight">
								{if $currentContext}{$currentContext->getLocalizedName()|escape}{else}{$siteTitle|escape}{/if}
							</p>
							<p class="text-sm text-gold-300/90">{translate key="plugins.themes.ayarrasuli.hero.defaultTagline"}</p>
						</div>
					</div>
					{if $currentContext && $currentContext->getLocalizedData('description')}
						<div class="text-sm text-ivory-50/80 leading-relaxed max-w-prose">
							{$currentContext->getLocalizedData('description')|strip_unsafe_html}
						</div>
					{/if}
				</div>

				<div>
					<h2 class="font-display text-base font-bold text-gold-300 mb-4">{translate key="plugins.themes.ayarrasuli.footer.quickLinks"}</h2>
					{capture assign="ayFooterMenu"}
						{load_menu name="arrasuliQuickLinks" id="arrasuliQuickLinks" ulClass="space-y-2 text-sm"}
					{/capture}
					{if $ayFooterMenu|trim}
						<nav aria-label="{translate key="plugins.themes.ayarrasuli.footer.quickLinks"}">{$ayFooterMenu}</nav>
					{else}
						{capture assign="primaryFooterMenu"}
							{load_menu name="primary" id="footerPrimaryNav" ulClass="space-y-2 text-sm"}
						{/capture}
						<nav aria-label="{translate key="plugins.themes.ayarrasuli.footer.quickLinks"}">{$primaryFooterMenu}</nav>
					{/if}
				</div>

				<div>
					<h2 class="font-display text-base font-bold text-gold-300 mb-4">{translate key="plugins.themes.ayarrasuli.footer.contact"}</h2>
					<ul class="space-y-3 text-sm text-ivory-50/85">
						{assign var=ayFooterAddress value=$activeTheme->getLocalizedOption('footerAddress')}
						{assign var=ayFooterEmail value=$activeTheme->getOption('footerEmail')}
						{assign var=ayFooterPhone value=$activeTheme->getOption('footerPhone')}
						{if $ayFooterAddress}
							<li class="flex gap-2"><i class="bx bx-map text-gold-400 mt-0.5" aria-hidden="true"></i><span>{$ayFooterAddress|escape|nl2br}</span></li>
						{elseif $currentContext && $currentContext->getData('mailingAddress')}
							<li class="flex gap-2"><i class="bx bx-map text-gold-400 mt-0.5" aria-hidden="true"></i><span>{$currentContext->getData('mailingAddress')|strip_unsafe_html|nl2br}</span></li>
						{/if}
						{if $ayFooterEmail}
							<li class="flex gap-2"><i class="bx bx-envelope text-gold-400 mt-0.5" aria-hidden="true"></i><a class="hover:text-gold-300 break-all" href="mailto:{$ayFooterEmail|escape}">{$ayFooterEmail|escape}</a></li>
						{elseif $currentContext && $currentContext->getData('contactEmail')}
							<li class="flex gap-2"><i class="bx bx-envelope text-gold-400 mt-0.5" aria-hidden="true"></i><a class="hover:text-gold-300 break-all" href="mailto:{$currentContext->getData('contactEmail')|escape}">{$currentContext->getData('contactEmail')|escape}</a></li>
						{/if}
						{if $ayFooterPhone}
							<li class="flex gap-2"><i class="bx bx-phone text-gold-400 mt-0.5" aria-hidden="true"></i><span>{$ayFooterPhone|escape}</span></li>
						{elseif $currentContext && $currentContext->getData('contactPhone')}
							<li class="flex gap-2"><i class="bx bx-phone text-gold-400 mt-0.5" aria-hidden="true"></i><span>{$currentContext->getData('contactPhone')|escape}</span></li>
						{/if}
					</ul>
				</div>

				<div>
					<h2 class="font-display text-base font-bold text-gold-300 mb-4">{translate key="about.aboutThisPublishingSystem"}</h2>
					{if $pageFooter}
						<div class="pkp_footer_content text-sm text-ivory-50/80 leading-relaxed">
							{$pageFooter}
						</div>
					{/if}
					<div class="pkp_brand_footer mt-4">
						<a class="inline-flex items-center gap-2 text-sm text-ivory-50/75 hover:text-gold-300" href="{url page="about" op="aboutThisPublishingSystem"}">
							<img class="h-8 w-auto opacity-90" alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}">
						</a>
					</div>
				</div>
			</div>

			<div class="mt-10 pt-5 border-t border-gold-500/20 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4 text-sm text-ivory-50/70">
				<p>
					&copy; {$smarty.now|date_format:"%Y"} {if $currentContext}{$currentContext->getLocalizedName()|escape}{else}{$siteTitle|escape}{/if}. {translate key="plugins.themes.ayarrasuli.footer.copyright"}
				</p>
				{assign var=ayFooterNote value=$activeTheme->getLocalizedOption('footerNote')}
				{if $ayFooterNote}<p class="sm:text-right">{$ayFooterNote|escape}</p>{/if}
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
