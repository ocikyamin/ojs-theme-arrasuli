{**
 * plugins/themes/ayarrasuli/templates/frontend/objects/galley_link.tpl
 *}
{if $parent instanceOf Issue}
	{assign var="page" value="issue"}
	{assign var="parentId" value=$parent->getBestIssueId()}
	{assign var="path" value=$parentId|to_array:$galley->getBestGalleyId()}
{else}
	{assign var="page" value="article"}
	{assign var="parentId" value=$parent->getBestId()}
	{if $publication && $publication->getId() !== $parent->getCurrentPublication()->getId()}
		{assign var="path" value=$parentId|to_array:"version":$publication->getId():$galley->getBestGalleyId()}
	{else}
		{assign var="path" value=$parentId|to_array:$galley->getBestGalleyId()}
	{/if}
{/if}
{$isRestricted = false}
{if $hasAccess}
	{$isRestricted = $restricted|default:false}
{/if}
{if $purchaseArticleEnabled && $isRestricted && $purchaseFee}
	{assign var="isPaid" value=true}
	{if isset($parentId) && isset($user)}
		{assign var="isPaid" value=$hasAccess}
	{/if}
	{assign var="type" value="subscription"}
	{assign var="page" value="article"}
	{if $isPaid}
		{assign var="path" value=$parentId|to_array:$galley->getBestGalleyId()}
		{assign var="remoteUrl" value=""}
	{else}
		{assign var="path" value=$parentId}
		{assign var="remoteUrl" value=$purchaseProofUrl|escape}
	{/if}
{/if}
{if !$type}
	{if $isRestricted || !$hasAccess}
		{assign var=type value="restricted"}
	{elseif $galley->getData('urlRemote')}
		{assign var=type value="remote"}
		{assign var=remoteUrl value=$galley->getData('urlRemote')|escape}
		{assign var=path value=""}
	{/if}
{/if}
<a class="obj_galley_link {$type|escape}{if $isSupplementary} is_supplementary{/if} inline-flex items-center gap-2 min-h-[44px] px-3 py-2 rounded-md border border-maroon-900/15 dark:border-gold-500/25 bg-ivory-50 dark:bg-maroon-950/40 text-sm font-semibold text-maroon-900 dark:text-gold-200 hover:bg-maroon-900 hover:text-white dark:hover:bg-gold-500 dark:hover:text-maroon-950 transition-colors focus:outline-none focus:ring-2 focus:ring-gold-500" href="{if $remoteUrl}{$remoteUrl}{else}{url page=$page op="view" path=$path}{/if}"{if $id} id="{$id}"{/if}{if $labelledBy} aria-labelledby={$labelledBy}{/if}{if $remoteUrl} target="_blank" rel="noopener noreferrer"{/if}{if $onclick} onclick="{$onclick|escape}"{/if}>
	<i class="bx {if $isSupplementary}bx-paperclip{else}bxs-file-pdf{/if}" aria-hidden="true"></i>
	<span>{$galley->getGalleyLabel()|escape}</span>
	{if $isRestricted}<i class="bx bx-lock-alt text-xs" aria-hidden="true"></i>{/if}
</a>
