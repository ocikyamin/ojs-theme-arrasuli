<?php

namespace APP\plugins\themes\ayarrasuli;

use APP\core\Application;
use PKP\core\PKPSessionGuard;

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
    public const OPTION_FOOTER_EMAIL = 'footerEmail';
    public const OPTION_FOOTER_PHONE = 'footerPhone';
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

        $this->addOption(self::OPTION_HERO_TAGLINE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroTagline.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroTagline.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_HERO_TITLE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroTitle.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroTitle.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_HERO_SUBTITLE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroSubtitle.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroSubtitle.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption('brandArabicAccent', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.brandArabicAccent.label'),
            'description' => __('plugins.themes.ayarrasuli.option.brandArabicAccent.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption('heroBadgeLabel', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroBadgeLabel.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroBadgeLabel.description'),
            'isMultilingual' => true,
        ]);

        $this->addOption('heroArabicTitle', 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.heroArabicTitle.label'),
            'description' => __('plugins.themes.ayarrasuli.option.heroArabicTitle.description'),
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

        $this->addOption(self::OPTION_SHOW_ANNOUNCEMENTS, 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showAnnouncements.label'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showAnnouncements.option')],
            ],
            'default' => true,
        ]);

        $this->addOption(self::OPTION_ENABLE_PWA, 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.enablePwa.label'),
            'description' => __('plugins.themes.ayarrasuli.option.enablePwa.description'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.enablePwa.option')],
            ],
            'default' => true,
        ]);

        $this->addOption(self::OPTION_SHOW_INSTALL, 'FieldOptions', [
            'label' => __('plugins.themes.ayarrasuli.option.showInstallButton.label'),
            'description' => __('plugins.themes.ayarrasuli.option.showInstallButton.description'),
            'options' => [
                ['value' => true, 'label' => __('plugins.themes.ayarrasuli.option.showInstallButton.option')],
            ],
            'default' => true,
        ]);

        $this->addOption(self::OPTION_FOOTER_ADDRESS, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.footerAddress.label'),
            'isMultilingual' => true,
        ]);

        $this->addOption(self::OPTION_FOOTER_EMAIL, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.footerEmail.label'),
        ]);

        $this->addOption(self::OPTION_FOOTER_PHONE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.footerPhone.label'),
        ]);

        $this->addOption(self::OPTION_FOOTER_NOTE, 'FieldText', [
            'label' => __('plugins.themes.ayarrasuli.option.footerNote.label'),
            'isMultilingual' => true,
        ]);

        $this->addStyle('ayarrasuli-app', 'resources/dist/app.css');
        $this->addScript('ayarrasuli-app', 'resources/dist/theme.js');
        $this->addStyle('ayarrasuli-wizard', 'resources/dist/wizard.css', [
            'contexts' => ['backend'],
            'priority' => \PKP\template\PKPTemplateManager::STYLE_SEQUENCE_LATE,
        ]);
        $this->addScript('ayarrasuli-wizard', 'resources/src/js/wizard.js', [
            'contexts' => ['backend'],
            'priority' => \PKP\template\PKPTemplateManager::STYLE_SEQUENCE_LATE,
        ]);

        $this->addMenuArea(['primary', 'user', 'arrasuliFooter', 'arrasuliQuickLinks']);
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
