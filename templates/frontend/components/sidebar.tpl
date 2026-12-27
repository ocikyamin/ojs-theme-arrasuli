{**
 * plugins/themes/ayarrasuli/templates/frontend/components/sidebar.tpl
 * Dynamic, theme-styled sidebar + OJS sidebar blocks.
 *}
{capture assign="aySidebarActionsMenu"}
	{load_menu name="arrasuliSidebarActions" id="arrasuliSidebarActions" ulClass="ay-sidebar-actions-list"}
{/capture}
{capture assign="aySidebarIndexingMenu"}
	{load_menu name="arrasuliSidebarIndexing" id="arrasuliSidebarIndexing" ulClass="ay-sidebar-indexing-list"}
{/capture}

{if $aySidebarActionsMenu|trim}
<section class="ay-sidebar-card ay-sidebar-card--action" aria-labelledby="ay-sidebar-actions-title">
	<div class="ay-sidebar-card__head">
		<i class="bx bxs-zap text-gold-400 text-xl" aria-hidden="true"></i>
		<h2 id="ay-sidebar-actions-title" class="ay-sidebar-card__title ay-sidebar-card__title--light">{translate key="plugins.themes.ayarrasuli.sidebar.quickActions"}</h2>
	</div>
	<nav aria-label="{translate key="plugins.themes.ayarrasuli.sidebar.quickActions"}">
		{$aySidebarActionsMenu}
	</nav>
</section>
{else}
{capture assign="ayPrimaryActionUrl"}{if $activeTheme && $activeTheme->getOption('primaryCtaUrl')}{$activeTheme->getOption('primaryCtaUrl')|escape}{else}{url page="about" op="submissions"}{/if}{/capture}
<section class="ay-sidebar-card ay-sidebar-card--action" aria-labelledby="ay-sidebar-actions-title">
	<div class="ay-sidebar-card__head">
		<i class="bx bxs-zap text-gold-400 text-xl" aria-hidden="true"></i>
		<h2 id="ay-sidebar-actions-title" class="ay-sidebar-card__title ay-sidebar-card__title--light">{translate key="plugins.themes.ayarrasuli.sidebar.quickActions"}</h2>
	</div>
	<div class="ay-sidebar-actions-list ay-sidebar-actions-list--fallback">
		<a class="ay-action-primary btn-glossy-gold" href="{$ayPrimaryActionUrl}">
			<span class="ay-action-primary__label"><i class="bx bxs-paper-plane" aria-hidden="true"></i><span>{translate key="plugins.themes.ayarrasuli.sidebar.onlineSubmission"}</span></span>
			<i class="bx bx-chevron-right" aria-hidden="true"></i>
		</a>
		<a class="ay-action-secondary" href="{url page="about" op="submissions"}">
			<span class="ay-action-secondary__label"><i class="bx bx-book-content text-gold-400" aria-hidden="true"></i><span>{translate key="plugins.themes.ayarrasuli.sidebar.authorGuidelines"}</span></span>
			<i class="bx bx-chevron-right text-gold-400" aria-hidden="true"></i>
		</a>
		<a class="ay-action-secondary" href="{url page="issue" op="archive"}">
			<span class="ay-action-secondary__label"><i class="bx bx-collection text-gold-400" aria-hidden="true"></i><span>{translate key="plugins.themes.ayarrasuli.sidebar.browseIssues"}</span></span>
			<i class="bx bx-chevron-right text-gold-400" aria-hidden="true"></i>
		</a>
	</div>
</section>
{/if}

{assign var=ayShowArticleTemplateCard value=$activeTheme->getOption('showArticleTemplateCard')}
{if $ayShowArticleTemplateCard !== false}
{capture assign="ayArticleTemplateUrl"}{if $activeTheme && $activeTheme->getOption('articleTemplateUrl')}{$activeTheme->getOption('articleTemplateUrl')|escape}{else}{url page="about" op="submissions"}{/if}{/capture}
{capture assign="ayArticleTemplateImageUrl"}{if $activeTheme && $activeTheme->getOption('articleTemplateImageUrl')}{$activeTheme->getOption('articleTemplateImageUrl')|escape}{else}{$baseUrl}/plugins/themes/ayarrasuli/resources/images/template_merah.png{/if}{/capture}
<section class="ay-sidebar-card ay-sidebar-card--template" aria-labelledby="ay-sidebar-template-title">
	<div class="ay-template-card__head">
		<span class="ay-template-card__head-glow" aria-hidden="true"></span>
		<div class="ay-template-card__head-inner">
			<span class="ay-template-card__icon" aria-hidden="true"><i class="bx bxs-file-doc"></i></span>
			<div class="min-w-0">
				<p class="ay-template-card__eyebrow">{translate key="plugins.themes.ayarrasuli.sidebar.quickActions"}</p>
				<h2 id="ay-sidebar-template-title" class="ay-template-card__title">{translate key="plugins.themes.ayarrasuli.sidebar.articleTemplate"}</h2>
			</div>
		</div>
	</div>
	<div class="ay-template-card__body">
		<a class="ay-template-btn group" href="{$ayArticleTemplateUrl}"{if $activeTheme && $activeTheme->getOption('articleTemplateUrl')} target="_blank" rel="noopener noreferrer"{/if} aria-label="{translate key="plugins.themes.ayarrasuli.sidebar.articleTemplateCta"}">
			<img class="ay-template-btn-img" src="{$ayArticleTemplateImageUrl}" alt="{translate key="plugins.themes.ayarrasuli.sidebar.articleTemplateCta"|escape}" loading="lazy">
		</a>
	</div>
</section>
{/if}

{if $aySidebarIndexingMenu|trim}
<section class="ay-sidebar-card" aria-labelledby="ay-sidebar-indexing-title">
	<div class="ay-sidebar-card__head ay-sidebar-card__head--between">
		<h2 id="ay-sidebar-indexing-title" class="ay-sidebar-card__title">{translate key="plugins.themes.ayarrasuli.sidebar.indexing"}</h2>
		<i class="bx bxs-check-shield text-gold-600 dark:text-gold-400 text-xl" aria-hidden="true"></i>
	</div>
	<nav aria-label="{translate key="plugins.themes.ayarrasuli.sidebar.indexing"}">
		{$aySidebarIndexingMenu}
	</nav>
</section>
{/if}

{if $sidebarCode}
<div class="ay-sidebar-ojs-blocks">
	{$sidebarCode}
</div>
{/if}
