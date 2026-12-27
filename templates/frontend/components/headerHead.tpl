{**
 * plugins/themes/ayarrasuli/templates/frontend/components/headerHead.tpl
 *}
<head>
	<meta charset="{$defaultCharset|escape}">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>
		{$pageTitleTranslated|strip_tags}
		{if $requestedPage|escape|default:"index" != 'index' && $currentContext && $currentContext->getLocalizedName()}
			| {$currentContext->getLocalizedName()}
		{/if}
	</title>

	{load_header context="frontend"}
	{load_stylesheet context="frontend"}

	<meta name="theme-color" content="#3D0A14">
	<meta name="mobile-web-app-capable" content="yes">
	<meta name="apple-mobile-web-app-capable" content="yes">
	{assign var=ayEnablePwa value=$activeTheme->getOption('enablePwa')}
	{if $ayEnablePwa}
		{capture assign="ayPwaName"}{if $currentContext}{$currentContext->getLocalizedName()}{else}{$siteTitle|default:$applicationName}{/if}{/capture}
		{capture assign="ayHomeUrlForManifest"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
		{capture assign="ayPwaScopeForManifest"}{if $currentContext}{$baseUrl}/index.php/{$currentContext->getPath()}/{else}{$baseUrl}/{/if}{/capture}
		<link rel="manifest" href="{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/manifest.php?start={$ayHomeUrlForManifest|escape:"url"}&amp;scope={$ayPwaScopeForManifest|escape:"url"}&amp;name={$ayPwaName|escape:"url"}&amp;short={$ayPwaName|truncate:24:""|escape:"url"}">
	{/if}
	<link rel="icon" href="{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/icons/icon-192.png" type="image/png" sizes="192x192">
	<link rel="icon" href="{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/icons/icon-192.svg" type="image/svg+xml">
	<link rel="apple-touch-icon" href="{$baseUrl}/plugins/themes/ayarrasuli/resources/pwa/icons/icon-192.png">

	{assign var=ayDefaultMode value=$activeTheme->getOption('defaultColorMode')}
	{if !$ayDefaultMode}{assign var=ayDefaultMode value='light'}{/if}
	<script>
		(function() {
			try {
				var mode = localStorage.getItem('ayarrasuli-color-mode') || {$ayDefaultMode|json_encode};
				var prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
				var resolved = mode === 'system' ? (prefersDark ? 'dark' : 'light') : mode;
				if (resolved === 'dark') document.documentElement.classList.add('dark');
			} catch (e) {}
		})();
	</script>
</head>
