{**
 * plugins/themes/ayarrasuli/templates/frontend/pages/article.tpl
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$article->getCurrentPublication()->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}

<div class="page page_article">
	{include file="frontend/objects/article_details.tpl"}
</div>

{include file="frontend/components/footer.tpl"}
