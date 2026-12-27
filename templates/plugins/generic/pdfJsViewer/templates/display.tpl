{**
 * plugins/themes/ayarrasuli/templates/plugins/generic/pdfJsViewer/templates/display.tpl
 *
 * AR-RASULI override for the PDF.js galley viewer.
 *
 * @hook Templates::Common::Footer::PageFooter []
 *}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset={$defaultCharset|escape}" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0" />
	<title>
	{if $isTitleHtml}
		{translate key="article.pageTitle" title=$title|strip_tags|escape}
	{else}
		{translate key="article.pageTitle" title=$title|escape}
	{/if}
	</title>

	{load_header context="frontend" headers=$headers}
	{load_stylesheet context="frontend" stylesheets=$stylesheets}
	{load_script context="frontend" scripts=$scripts}
</head>
<body class="pkp_page_{$requestedPage|escape} pkp_op_{$requestedOp|escape} min-h-screen flex flex-col bg-ivory-50 dark:bg-maroon-950 text-ink-900 dark:text-ivory-50 font-body antialiased">

	<header class="shrink-0 bg-maroon-950 text-surface-white border-b border-gold-500/30">
		<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-3">
			<div class="flex items-center gap-3 sm:gap-4">
				<a href="{$parentUrl|escape}" class="inline-flex items-center justify-center w-10 h-10 rounded-md border border-gold-500/35 bg-maroon-900/70 text-gold-300 hover:bg-maroon-800 hover:text-gold-200 transition-colors shrink-0" aria-label="{if $submission}{translate key="article.return"}{else}{translate key="issue.return"}{/if}" title="{if $submission}{translate key="article.return"}{else}{translate key="issue.return"}{/if}">
					<i class="bx bx-arrow-back text-xl" aria-hidden="true"></i>
				</a>

				<div class="min-w-0 flex-1">
					<p class="font-label text-[10px] sm:text-xs uppercase tracking-[0.14em] text-gold-400/90 mb-0.5">
						{if $galley}{$galley->getGalleyLabel()|escape}{else}{translate key="common.fullText"}{/if}
					</p>
					<h1 class="font-display text-sm sm:text-base lg:text-lg font-bold text-surface-white truncate">
						{if $isTitleHtml}{$title|strip_unsafe_html}{else}{$title|escape}{/if}
					</h1>
				</div>

				<a href="{$pdfUrl|escape}" class="btn-glossy-gold inline-flex items-center justify-center gap-2 min-h-[44px] px-3 sm:px-4 py-2 rounded-md text-sm font-bold shrink-0" download="download">
					<i class="bx bx-download text-lg" aria-hidden="true"></i>
					<span class="hidden sm:inline">{translate key="common.download"}</span>
					<span class="pkp_screen_reader sm:hidden">{translate key="common.downloadPdf"}</span>
				</a>
			</div>
		</div>
	</header>

	<script type="text/javascript">
		// Creating iframe's src in JS instead of Smarty so that EZProxy-using sites can find our domain in $pdfUrl and do their rewrites on it.
		(function() {ldelim}
			var urlBase = "{$pluginUrl}/pdf.js/web/viewer.html?file=";
			var pdfUrl = {$pdfUrl|json_encode:JSON_UNESCAPED_SLASHES};
			function setViewerSrc() {ldelim}
				var iframe = document.querySelector('#pdfCanvasContainer iframe');
				if (iframe) iframe.setAttribute('src', urlBase + encodeURIComponent(pdfUrl));
			{rdelim}
			if (document.readyState === 'loading') {ldelim}
				document.addEventListener('DOMContentLoaded', setViewerSrc);
			{rdelim} else {ldelim}
				setViewerSrc();
			{rdelim}
		{rdelim})();
	</script>

	<main class="flex-1 min-h-0 flex flex-col bg-maroon-950">
		{if !$isLatestPublication}
			<div class="shrink-0 bg-gold-500 text-maroon-950 px-4 py-2 text-sm font-semibold text-center">
				<div role="alert">{$datePublished}</div>
			</div>
		{/if}
		<div id="pdfCanvasContainer" class="galley_view relative flex-1 min-h-[500px] w-full{if !$isLatestPublication} galley_view_with_notice{/if}">
			<iframe class="absolute inset-0 w-full h-full border-0 bg-white" src="" title="{$galleyTitle}" allow="fullscreen" webkitallowfullscreen="webkitallowfullscreen"></iframe>
		</div>
	</main>

	{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
