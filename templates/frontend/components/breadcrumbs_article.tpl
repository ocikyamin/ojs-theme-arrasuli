{**
 * plugins/themes/ayarrasuli/templates/frontend/components/breadcrumbs_article.tpl
 *}
<nav class="cmp_breadcrumbs mb-5" role="navigation" aria-label="{translate key="navigation.breadcrumbLabel"}">
	<ol class="flex flex-wrap items-center gap-x-2 gap-y-1 text-sm text-ink-600 dark:text-ivory-50/75 m-0 p-0 list-none">
		<li class="inline-flex items-center gap-2">
			<a class="hover:text-maroon-800 dark:hover:text-gold-300 underline-offset-2 hover:underline" href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">{translate key="common.homepageNavigationLabel"}</a>
			<span class="separator text-gold-600 dark:text-gold-400" aria-hidden="true">/</span>
		</li>
		<li class="inline-flex items-center gap-2">
			<a class="hover:text-maroon-800 dark:hover:text-gold-300 underline-offset-2 hover:underline" href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">{translate key="navigation.archives"}</a>
			<span class="separator text-gold-600 dark:text-gold-400" aria-hidden="true">/</span>
		</li>
		<li class="inline-flex items-center gap-2">
			<a class="hover:text-maroon-800 dark:hover:text-gold-300 underline-offset-2 hover:underline" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">{$issue->getIssueIdentification()|escape}</a>
			<span class="separator text-gold-600 dark:text-gold-400" aria-hidden="true">/</span>
		</li>
		<li class="current text-maroon-900 dark:text-gold-200 font-medium">
			<span aria-current="page">
				{if $currentTitleKey}{translate key=$currentTitleKey}{else}{$currentTitle|escape}{/if}
			</span>
		</li>
	</ol>
</nav>
