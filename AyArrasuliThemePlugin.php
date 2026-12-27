<?php

namespace APP\plugins\themes\ayarrasuli;

use APP\core\Application;
use PKP\core\PKPSessionGuard;
use PKP\plugins\Hook;

class AyArrasuliThemePlugin extends \PKP\plugins\ThemePlugin
{
    public const OPTION_SHOW_HERO = 'showHero';
    public const OPTION_SHOW_INSTALL = 'showInstallButton';
    public const OPTION_ENABLE_PWA = 'enablePwa';
    public const OPTION_DEFAULT_MODE = 'defaultColorMode';
    public const OPTION_HERO_TAGLINE = 'heroTagline';
    public const OPTION_HERO_TITLE = 'heroTitle';
    public const OPTION_HERO_SUBTITLE = 'heroSubtitle';
    public const OPTION_PRIMARY_CTA_LABEL = 'primaryCtaLabel';
    public const OPTION_PRIMARY_CTA_URL = 'primaryCtaUrl';
    public const OPTION_SECONDARY_CTA_LABEL = 'secondaryCtaLabel';
    public const OPTION_SECONDARY_CTA_URL = 'secondaryCtaUrl';
    public const OPTION_SHOW_ANNOUNCEMENTS = 'showAnnouncements';
    public const OPTION_FOOTER_ADDRESS = 'footerAddress';
    public const OPTION_FOOTER_NOTE = 'footerNote';

    /**
     * @copydoc ThemePlugin::isActive()
     */
    public function isActive()
    {
        if (PKPSessionGuard::isSessionDisable()) {
            return true;
        }
        return parent::isActive();
    }

    /**
     * @copydoc ThemePlugin::init()
     */
    public function init()
    {
        $request = \APP\core\Application::get()->getRequest();
        $context = $request->getContext();
        $publicFileManager = new \APP\file\PublicFileManager();

        // A. Global / Tampilan
        $this->addOption(self::OPTION_DEFAULT_MODE, 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.ayarrasuli.option.defaultColorMode.label'),
            'description' => __('plugins.themes.ayarrasuli.option.defaultColorMode.description'),
            'options' => [
                ['value' => 'light', 'label' => __('plugins.themes.ayarrasuli.option.defaultColorMode.light')],
                ['value' => 'dark', 'label' => __('plugins.themes.ayarrasuli.option.defaultColorMode.dark')],
                ['value' => 'system', 'label' => __('plugins.themes.ayarrasuli.option.defaultColorMode.system')],
            ],
            'default' => 'light',
        ]);

        $this->addOption(self::OPTION_SHOW_HERO, 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showHero.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showHero.option')],
            ],
            'default' => true,
        ]);

        // B. PWA (dekat global)
        $this->addOption('pwaSettings', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.pwaSettings.label'),
            'description' => __('plugins.themes.ayarrasuli.option.pwaSettings.description'),
            'options' => [
                ['value' => 'enablePwa', 'label' => __('plugins.themes.ayarrasuli.option.enablePwa.option')],
                ['value' => 'showInstallButton', 'label' => __('plugins.themes.ayarrasuli.option.showInstallButton.option')],
            ],
            'default' => ['enablePwa', 'showInstallButton'],
        ]);

        // C. Top Bar
        $this->addOption('topBarSettings', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.topBarSettings.label'),
            'description' => __('plugins.themes.ayarrasuli.option.topBarSettings.description'),
            'options' => [
                ['value' => 'showTopBarIssn', 'label' => __('plugins.themes.ayarrasuli.option.showTopBarIssn.option')],
                ['value' => 'showTopBarEmail', 'label' => __('plugins.themes.ayarrasuli.option.showTopBarEmail.option')],
            ],
            'default' => ['showTopBarIssn', 'showTopBarEmail'],
        ]);

        $this->addOption('issnPlaceholder', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.issnPlaceholder.label'),
            'description' => __('plugins.themes.ayarrasuli.option.issnPlaceholder.description'),
            'default' => 'xxxx-xxxx',
        ]);

        // D. Header & Brand

        // E. Hero Beranda
        $this->addOption('heroBadgeLabel', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroBadgeLabel.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroBadgeLabel.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_HERO_TITLE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroTitle.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroTitle.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_HERO_TAGLINE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroTagline.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroTagline.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_HERO_SUBTITLE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroSubtitle.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroSubtitle.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption('showHeroSearch', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showHeroSearch.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showHeroSearch.option')],
            ],
            'default' => true,
        ]);

        $this->addOption('showHeroMetrics', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showHeroMetrics.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showHeroMetrics.option')],
            ],
            'default' => true,
        ]);

        $this->addOption('heroDoiPrefix', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroDoiPrefix.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroDoiPrefix.description'),
        ]);

        $this->addOption('heroIndexing', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroIndexing.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroIndexing.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption('heroReviewTime', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroReviewTime.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroReviewTime.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_PRIMARY_CTA_LABEL, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.primaryCtaLabel.label'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_PRIMARY_CTA_URL, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.primaryCtaUrl.label'),
            'description' => __('plugins.themes.ayarrasuli.option.primaryCtaUrl.description'),
        ]);

        $this->addOption(self::OPTION_SECONDARY_CTA_LABEL, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.secondaryCtaLabel.label'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_SECONDARY_CTA_URL, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.secondaryCtaUrl.label'),
            'description' => __('plugins.themes.ayarrasuli.option.secondaryCtaUrl.description'),
        ]);

        // F. Beranda / Homepage
        $this->addOption(self::OPTION_SHOW_ANNOUNCEMENTS, 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showAnnouncements.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showAnnouncements.option')],
            ],
            'default' => true,
        ]);

        $this->addOption('showDescriptionInJournalIndex', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showDescriptionInJournalIndex.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showDescriptionInJournalIndex.option')],
            ],
            'default' => false,
        ]);

        $this->addOption('useHomepageImageAsHeader', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.useHomepageImageAsHeader.label'),
            'description' => __('plugins.themes.ayarrasuli.option.useHomepageImageAsHeader.description'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.useHomepageImageAsHeader.option')],
            ],
            'default' => false,
        ]);

        // G. Sidebar
        $this->addOption('showArticleTemplateCard', 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showArticleTemplateCard.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showArticleTemplateCard.option')],
            ],
            'default' => true,
        ]);

        $this->addOption('articleTemplateUrl', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.articleTemplateUrl.label'),
            'description' => __('plugins.themes.ayarrasuli.option.articleTemplateUrl.description'),
        ]);

        $this->addOption('articleTemplateImageUrl', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.articleTemplateImageUrl.label'),
            'description' => __('plugins.themes.ayarrasuli.option.articleTemplateImageUrl.description'),
        ]);

        // H. Footer
        $this->addOption(self::OPTION_FOOTER_ADDRESS, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.footerAddress.label'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_FOOTER_NOTE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.footerNote.label'),
            'isMultilingual' => true,
        ]);

        $this->addOption('footerMapEmbed', 'FieldTextarea', [
            'label' => __('plugins.themes.ayarrasuli.option.footerMapEmbed.label'),
            'description' => __('plugins.themes.ayarrasuli.option.footerMapEmbed.description'),
        ]);

        $this->addOption('footerHyperlinks', 'FieldTextarea', [
            'label' => __('plugins.themes.ayarrasuli.option.footerHyperlinks.label'),
            'description' => __('plugins.themes.ayarrasuli.option.footerHyperlinks.description'),
        ]);

        $assetVersion = '0.1.1.1';
        $this->addStyle('ayarrasuli-app', 'resources/dist/app.css', ['inline' => false]);
        $this->addScript('ayarrasuli-app', 'resources/dist/theme.js');
        // Cache-bust theme assets (OJS addStyle/addScript don't version dist files by default).
        \PKP\plugins\Hook::add('TemplateManager::display', function ($hookName, $args) use ($assetVersion) {
            $templateMgr = $args[0] ?? null;
            $template = $args[1] ?? null;
            if (!$templateMgr || !is_string($template) || strpos($template, 'frontend/') !== 0) {
                return false;
            }
            $styles = (array) $templateMgr->getTemplateVars('styles');
            if (isset($styles['ayarrasuli-app']['style'])) {
                $styles['ayarrasuli-app']['style'] = $styles['ayarrasuli-app']['style'] . '?v=' . rawurlencode($assetVersion);
                $templateMgr->assign('styles', $styles);
            }
            $scripts = (array) $templateMgr->getTemplateVars('scripts');
            if (isset($scripts['ayarrasuli-app']['script'])) {
                $scripts['ayarrasuli-app']['script'] = $scripts['ayarrasuli-app']['script'] . '?v=' . rawurlencode($assetVersion);
                $templateMgr->assign('scripts', $scripts);
            }
            return false;
        });
        $this->addStyle('ayarrasuli-wizard', 'resources/dist/wizard.css', [
            'contexts' => ['backend'],
            'priority' => \PKP\template\PKPTemplateManager::STYLE_SEQUENCE_LATE,
        ]);
        $this->addScript('ayarrasuli-wizard', 'resources/src/js/wizard.js', [
            'contexts' => ['backend'],
            'priority' => \PKP\template\PKPTemplateManager::STYLE_SEQUENCE_LATE,
        ]);

        $this->addMenuArea(['primary', 'user', 'arrasuliFooter', 'arrasuliQuickLinks', 'arrasuliSidebarActions', 'arrasuliSidebarIndexing']);

        Hook::add('TemplateManager::display', [$this, 'addTemplateData']);
    }

    /**
     * Assign locale names/flags for frontend templates.
     */
    public function addTemplateData($hookName, $args)
    {
        $templateMgr = $args[0] ?? null;
        $template = $args[1] ?? null;
        if (!$templateMgr || !is_string($template)) {
            return false;
        }
        if (strpos($template, 'frontend/') !== 0) {
            return false;
        }
        $request = \APP\core\Application::get()->getRequest();
        $context = $request->getContext();
        if (!$context) {
            return false;
        }

        $localeFlags = [];
        $localeNames = [];
        try {
            $localeNames = $context->getSupportedLocaleNames();
        } catch (\Throwable $e) {
            $localeNames = [];
        }
        if (empty($localeNames)) {
            try {
                $site = $request->getSite();
                if ($site) {
                    $localeNames = $site->getSupportedLocaleNames();
                }
            } catch (\Throwable $e) {
                $localeNames = [];
            }
        }
        foreach ((array) $localeNames as $localeKey => $localeName) {
            $localeFlags[(string) $localeKey] = self::localeToFlag((string) $localeKey);
        }
        $templateMgr->assign('ayLocaleFlags', $localeFlags);
        $templateMgr->assign('ayLocaleNames', (array) $localeNames);
        return false;
    }

    protected static function localeToFlag(string $locale): string
    {
        $locale = str_replace('-', '_', $locale);
        $parts = explode('_', $locale);
        $lang = strtolower($parts[0] ?? '');
        $country = strtoupper($parts[1] ?? '');
        $langToCountry = [
            'en' => 'GB', 'id' => 'ID', 'ar' => 'SA', 'fr' => 'FR', 'de' => 'DE', 'es' => 'ES',
            'pt' => 'PT', 'ru' => 'RU', 'ja' => 'JP', 'zh' => 'CN', 'tr' => 'TR', 'it' => 'IT',
            'nl' => 'NL', 'fa' => 'IR', 'uk' => 'UA', 'pl' => 'PL', 'vi' => 'VN', 'th' => 'TH',
            'ko' => 'KR', 'ms' => 'MY', 'hi' => 'IN', 'sv' => 'SE', 'da' => 'DK', 'nb' => 'NO',
            'nn' => 'NO', 'no' => 'NO', 'fi' => 'FI', 'cs' => 'CZ', 'hu' => 'HU', 'ro' => 'RO',
            'el' => 'GR', 'he' => 'IL', 'sr' => 'RS', 'hr' => 'HR', 'sk' => 'SK', 'sl' => 'SI',
            'bg' => 'BG', 'ca' => 'ES', 'gl' => 'ES', 'eu' => 'ES', 'mk' => 'MK', 'az' => 'AZ',
            'be' => 'BY', 'uz' => 'UZ', 'kk' => 'KZ', 'tl' => 'PH', 'fil' => 'PH', 'bn' => 'BD',
            'ta' => 'IN', 'ur' => 'PK', 'sw' => 'KE', 'af' => 'ZA', 'am' => 'ET', 'so' => 'SO',
        ];
        if ($country === '' || strlen($country) !== 2) {
            $country = $langToCountry[$lang] ?? '';
        }
        if (strlen($country) !== 2) {
            return '🌐';
        }
        $flag = '';
        foreach (str_split($country) as $char) {
            $flag .= mb_chr(ord($char) - ord('A') + 0x1F1E6, 'UTF-8');
        }
        return $flag ?: '🌐';
    }

    public function getFooterHyperlinks(): array
    {
        $raw = $this->getOption('footerHyperlinks');
        if (!is_string($raw) || trim($raw) === '') {
            return [];
        }
        $links = [];
        foreach (preg_split('/\r\n|\r|\n/', $raw) as $line) {
            $line = trim($line);
            if ($line === '') {
                continue;
            }
            $parts = explode('|', $line, 2);
            $label = trim($parts[0] ?? '');
            $url = trim($parts[1] ?? '');
            if ($url === '') {
                $url = $label;
                $label = '';
            }
            $scheme = strtolower((string) parse_url($url, PHP_URL_SCHEME));
            if (!filter_var($url, FILTER_VALIDATE_URL) || !in_array($scheme, ['http', 'https'], true)) {
                continue;
            }
            if ($label === '') {
                $label = $url;
            }
            $links[] = ['label' => $label, 'url' => $url];
        }
        return $links;
    }

    public function getOption($name)
    {
        $grouped = [
            'enablePwa' => 'pwaSettings',
            'showInstallButton' => 'pwaSettings',
            'showTopBarIssn' => 'topBarSettings',
            'showTopBarEmail' => 'topBarSettings',
        ];
        if (isset($grouped[$name])) {
            $values = parent::getOption($grouped[$name]);
            if (is_array($values)) {
                return in_array($name, $values, true);
            }
            // Backward compat: read legacy per-option setting when group not saved yet.
            $context = \APP\core\Application::get()->getRequest()->getContext();
            $contextId = $context ? $context->getId() : \PKP\core\PKPApplication::SITE_CONTEXT_ID;
            $pluginSettingsDao = \PKP\db\DAORegistry::getDAO('PluginSettingsDAO');
            $legacy = $pluginSettingsDao->getSetting($contextId, $this->getName(), $name);
            if ($legacy !== null) {
                return !(!$legacy || $legacy === 'false');
            }
            $defaults = [
                'pwaSettings' => ['enablePwa', 'showInstallButton'],
                'topBarSettings' => ['showTopBarIssn', 'showTopBarEmail'],
            ];
            return in_array($name, $defaults[$grouped[$name]], true);
        }
        return parent::getOption($name);
    }

    public function getLocalizedOption(string $name, ?string $preferredLocale = null, ?string &$selectedLocale = null): mixed
    {
        $value = $this->getOption($name);
        if ($value === null || $value === '') {
            return '';
        }
        if (is_array($value)) {
            if (empty($value)) {
                return '';
            }
            try {
                return parent::getLocalizedOption($name, $preferredLocale, $selectedLocale);
            } catch (\TypeError $e) {
                foreach ($value as $v) {
                    if (is_string($v) && $v !== '') {
                        return $v;
                    }
                }
                return '';
            }
        }
        return is_string($value) ? $value : (string) $value;
    }

    public function getOptionValues(?int $contextId)
    {
        $values = parent::getOptionValues($contextId);
        foreach ([
            'pwaSettings' => ['enablePwa', 'showInstallButton'],
            'topBarSettings' => ['showTopBarIssn', 'showTopBarEmail'],
        ] as $groupName => $keys) {
            if (is_array($values[$groupName] ?? null)) {
                continue;
            }
            $pluginSettingsDao = \PKP\db\DAORegistry::getDAO('PluginSettingsDAO');
            $selected = [];
            $hasLegacy = false;
            foreach ($keys as $key) {
                $legacy = $pluginSettingsDao->getSetting($contextId, $this->getName(), $key);
                if ($legacy !== null) {
                    $hasLegacy = true;
                    if (!(!$legacy || $legacy === 'false')) {
                        $selected[] = $key;
                    }
                }
            }
            if ($hasLegacy) {
                $values[$groupName] = $selected;
            }
        }
        return $values;
    }

    public function getDisplayName()
    {
        return __('plugins.themes.ayarrasuli.name');
    }

    public function getDescription()
    {
        return __('plugins.themes.ayarrasuli.description');
    }
}
