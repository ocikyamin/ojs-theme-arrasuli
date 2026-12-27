{**
 * plugins/themes/ayarrasuli/templates/frontend/components/navigationMenu.tpl
 *
 * AR-RASULI override: hide the Register link from navigation menus.
 * Registration remains available from the login page.
 *}
{if $navigationMenu}
	<ul id="{$id|escape}" class="{$ulClass|escape} pkp_nav_list">
		{foreach key=field item=navigationMenuItemAssignment from=$navigationMenu->menuTree}
			{assign var=ayNavItem value=$navigationMenuItemAssignment->navigationMenuItem}
			{if !$ayNavItem->getIsDisplayed() || $ayNavItem->getType() == 'NMI_TYPE_USER_REGISTER'}
				{continue}
			{/if}
			<li class="{$liClass|escape}">
				<a href="{$ayNavItem->getUrl()}">
					{$ayNavItem->getLocalizedTitle()}
				</a>
				{if $ayNavItem->getIsChildVisible()}
					<ul>
						{foreach key=childField item=childNavigationMenuItemAssignment from=$navigationMenuItemAssignment->children}
							{assign var=ayChildNavItem value=$childNavigationMenuItemAssignment->navigationMenuItem}
							{if $ayChildNavItem->getIsDisplayed() && $ayChildNavItem->getType() != 'NMI_TYPE_USER_REGISTER'}
								<li class="{$liClass|escape}">
									<a href="{$ayChildNavItem->getUrl()}">
										{$ayChildNavItem->getLocalizedTitle()}
									</a>
								</li>
							{/if}
						{/foreach}
					</ul>
				{/if}
			</li>
		{/foreach}
	</ul>
{/if}
