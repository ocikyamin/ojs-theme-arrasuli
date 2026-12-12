{**
 * plugins/themes/ayarrasuli/templates/frontend/components/skipLinks.tpl
 *}
<nav class="sr-only focus-within:not-sr-only focus-within:fixed focus-within:top-2 focus-within:left-2 focus-within:z-[100] focus-within:bg-surface-white focus-within:text-ink-900 focus-within:p-3 focus-within:rounded-md focus-within:shadow-card-royal" aria-label="{translate key="navigation.skip.description"}">
	<a class="block underline focus:outline-none focus:ring-2 focus:ring-gold-500" href="#pkp_content_main">{translate key="navigation.skip.main"}</a>
	<a class="block underline focus:outline-none focus:ring-2 focus:ring-gold-500" href="#siteNav">{translate key="navigation.skip.nav"}</a>
	{if !$requestedPage || $requestedPage === 'index'}
		{if $activeTheme && $activeTheme->getOption('showDescriptionInJournalIndex')}
			<a class="block underline focus:outline-none focus:ring-2 focus:ring-gold-500" href="#homepageAbout">{translate key="navigation.skip.about"}</a>
		{/if}
		{if $numAnnouncementsHomepage && $announcements|@count}
			<a class="block underline focus:outline-none focus:ring-2 focus:ring-gold-500" href="#homepageAnnouncements">{translate key="navigation.skip.announcements"}</a>
		{/if}
		{if $issue}
			<a class="block underline focus:outline-none focus:ring-2 focus:ring-gold-500" href="#homepageIssue">{translate key="navigation.skip.issue"}</a>
		{/if}
	{/if}
	<a class="block underline focus:outline-none focus:ring-2 focus:ring-gold-500" href="#pkp_content_footer">{translate key="navigation.skip.footer"}</a>
</nav>
