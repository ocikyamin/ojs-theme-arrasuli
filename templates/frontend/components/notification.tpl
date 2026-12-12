{**
 * plugins/themes/ayarrasuli/templates/frontend/components/notification.tpl
 *}
<div class="cmp_notification {$type|escape|replace:' ':'_'}{if $size} {$size|escape}{/if}" role="alert">
	{if $messageKey}
		{translate key=$messageKey}
	{else}
		{$message|strip_unsafe_html}
	{/if}
</div>
