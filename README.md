# Tema AY Ar-Rasuli

Tema kustom [Open Journal Systems](https://pkp.sfu.ca/software/ojs/) 3.5 untuk jurnal **AR-RASULI: Jurnal Kajian Tarbiyah Islamiyah**. Dirancang mobile-first, PWA-ready, dan seluruh asset dimuat secara lokal tanpa CDN.

| | |
|---|---|
| **Developer** | Abdul Yamin, S.Pd., M.Kom |
| **Version** | 0.1.0.0 |
| **Kompatibilitas** | OJS 3.5.x |
| **Kategori** | `plugins.themes` |

---

## Daftar Isi

1. [Overview](#overview)
2. [Fitur Utama](#fitur-utama)
3. [Tech Stack](#tech-stack)
4. [Requirements](#requirements)
5. [Instalasi](#instalasi)
6. [Build dan Development](#build-dan-development)
7. [Theme Options](#theme-options)
8. [PWA](#pwa)
9. [Struktur Project](#struktur-project)
10. [Troubleshooting](#troubleshooting)
11. [License dan Credits](#license-dan-credits)

---

## Overview

Tema AY Ar-Rasuli mengusung identitas akademik bernuansa *royal* dengan palet maroon dan gold, tipografi Plus Jakarta Sans, Inter, dan Amiri, serta motif geometris Rub el Hizb. Tema ini override 44 template frontend OJS (components, objects, dan pages) tanpa mengubah core flow OJS seperti submission, login, register, search, dan download galley.

Nama tampilan dan deskripsi tema diambil dari locale:

```
plugins.themes.ayarrasuli.name
plugins.themes.ayarrasuli.description
```

Tersedia dalam bahasa Indonesia (`id`), Inggris (`en`), dan `en_US`.

## Fitur Utama

- **Desain royal maroon/gold** dengan aksen Arab opsional pada hero dan navbar.
- **Color mode light, dark, dan system** dengan persistence `localStorage` dan class `dark`.
- **Homepage dinamis**: hero, search, metric strip (DOI, indexing, review time, ISSN), current issue, daftar artikel, announcements, dan sidebar.
- **Halaman artikel**: abstract tab, metadata, galley/PDF, serta citation modal dengan tombol copy.
- **PWA lokal**: manifest dan service worker yang disajikan melalui endpoint PHP, plus install button.
- **Admin-manageable**: seluruh teks utama dapat diubah lewat Theme Options tanpa menyentuh kode.
- **Menu area khusus tema**: `arrasuliFooter` dan `arrasuliQuickLinks`.
- **Mobile-first dan aksesibel**: touch target minimal 44px, focus state, skip link, dan dukungan `prefers-reduced-motion`.
- **Tanpa CDN**: font, icon, CSS, dan JavaScript di-bundle dari dependency lokal.

## Tech Stack

| Layer | Teknologi |
|---|---|
| Plugin | PHP, `PKP\plugins\ThemePlugin` |
| Template | Smarty (OJS 3.5) |
| Build | Vite 8, PostCSS, Autoprefixer |
| Styling | Tailwind CSS 3 |
| Interaction | Vue 3, SweetAlert2 |
| Icon | Boxicons |
| Font | `@fontsource` untuk Plus Jakarta Sans, Inter, dan Amiri |
| PWA | Web App Manifest dan Service Worker |

## Requirements

| Kebutuhan | Version |
|---|---|
| OJS | 3.5.x |
| PHP | 8.1+ |
| Node.js | 20.19+ atau 22.12+ (khusus build asset) |
| npm | 10+ |
| HTTPS | Wajib untuk aktivasi PWA |

Node.js dan npm hanya diperlukan saat mengubah atau build ulang asset. Runtime OJS tetap berjalan dengan PHP/Smarty.

## Instalasi

### Via Plugin Gallery

Apabila tema tersedia di Plugin Gallery OJS:

1. Buka **Settings → Website → Plugins → Plugin Gallery**.
2. Cari **AY Ar-Rasuli**, lalu klik **Install**.
3. Aktifkan tema pada halaman **Plugins**.

### Manual Installation

1. Download release atau salin direktori tema ke instalasi OJS:

   ```text
   {OJS_ROOT}/plugins/themes/ayarrasuli/
   ```

2. Pastikan folder release sudah di-build dan berisi:

   ```text
   resources/dist/theme.js
   resources/dist/app.css
   resources/dist/fonts/
   ```

3. Masuk ke admin area OJS dan buka **Settings → Website → Plugins**.
4. Aktifkan **AY Ar-Rasuli Theme**.
5. Buka **Settings → Website → Appearance**, pilih **AY Ar-Rasuli Theme**, lalu simpan.
6. Sesuaikan konten melalui Theme Options (lihat [Theme Options](#theme-options)).

> Catatan: nama direktori harus alfanumerik. Gunakan `ayarrasuli`; nama dengan tanda hubung seperti `ay-arrasuli` ditolak oleh `PluginRegistry` OJS.

## Build dan Development

Asset tema di-build dari `resources/src/` ke `resources/dist/`. Jangan mengedit isi `resources/dist/` secara manual karena akan tertimpa saat build berikutnya.

### Setup

```bash
cd plugins/themes/ayarrasuli
npm install
```

### Scripts npm

| Script | Deskripsi |
|---|---|
| `npm run dev` | Development build dengan `vite build --watch`. |
| `npm run build` | Production build ke `resources/dist/`. |
| `npm run check` | Audit referensi CDN/HTTP eksternal pada source, template, dan PWA. |

### Output Build

```text
resources/dist/
├── app.css      # Tailwind + design token + @font-face
├── theme.js     # IIFE bundle (Vue, SweetAlert2, logika tema)
└── fonts/       # Font dan icon lokal
```

Selalu jalankan production build dan `npm run check` sebelum release:

```bash
npm run build
npm run check
```

## Theme Options

Semua opsi didefinisikan melalui `AyArrasuliThemePlugin::init()` menggunakan `addOption()` dan muncul di **Settings → Website → Appearance** saat tema aktif. Opsi yang dikosongkan akan memakai locale atau data konteks jurnal sebagai fallback.

### Identitas dan Hero

| Opsi | Deskripsi |
|---|---|
| `defaultColorMode` | Default color mode: `light`, `dark`, atau `system`. |
| `showHero` | Tampilkan atau sembunyikan hero di homepage. |
| `heroTagline` | Label singkat di atas judul hero. |
| `heroTitle` | Judul utama hero. |
| `heroSubtitle` | Teks pendukung di bawah judul. |
| `heroBadgeLabel` | Teks badge di atas hero. |
| `heroArabicTitle` | Aksen judul berbahasa Arab. |
| `brandArabicAccent` | Aksen Arab di samping nama jurnal pada navbar. |
| `showHeroSearch` | Tampilkan search form pada hero. |
| `showHeroMetrics` | Tampilkan metric strip pada hero. |
| `heroDoiPrefix` | Prefix DOI, misalnya `10.12345`. |
| `heroIndexing` | Teks indexing, misalnya `SINTA, Garuda, Google Scholar`. |
| `heroReviewTime` | Informasi review time, misalnya `4-6 Minggu`. |

### Call to Action

| Opsi | Deskripsi |
|---|---|
| `primaryCtaLabel` | Label tombol utama. |
| `primaryCtaUrl` | URL tombol utama. |
| `secondaryCtaLabel` | Label tombol sekunder. |
| `secondaryCtaUrl` | URL tombol sekunder. |

### Homepage dan PWA

| Opsi | Deskripsi |
|---|---|
| `showAnnouncements` | Tampilkan bagian announcements di homepage. |
| `enablePwa` | Aktifkan manifest, service worker, dan dukungan install. |
| `showInstallButton` | Tampilkan install button saat browser mendukung. |

### Footer

| Opsi | Deskripsi |
|---|---|
| `footerAddress` | Alamat pada footer. |
| `footerEmail` | Email kontak. |
| `footerPhone` | Nomor telepon. |
| `footerNote` | Catatan tambahan pada footer. |

### Menu Areas

Menu area didaftarkan melalui `addMenuArea()` dan diisi dari **Settings → Website → Setup → Navigation**:

| Area | Kegunaan |
|---|---|
| `primary` | Navigasi utama. |
| `user` | Menu pengguna. |
| `arrasuliFooter` | Link pada footer. |
| `arrasuliQuickLinks` | Quick links footer. |

## PWA

Dukungan PWA diaktifkan melalui opsi `enablePwa` dan hanya dimuat saat tema aktif.

- **Manifest**: `resources/pwa/manifest.php` mengirim `application/manifest+json` dengan `start_url`, `scope`, nama jurnal, dan icon lokal 192/512.
- **Service Worker**: `resources/pwa/sw.php` mengirim `Service-Worker-Allowed` lalu memuat `resources/pwa/sw.js`.
- **Registrasi**: `main.js` mendaftarkan service worker hanya pada HTTPS (atau `localhost`) dan saat konfigurasi `swUrl` tersedia.
- **Cache strategy**: navigasi HTML menggunakan *network-first*; static asset menggunakan *cache-first* dengan background update. Request non-GET serta route `login`, `submissions`, `management`, `dashboard`, `admin`, dan `api` tidak di-cache.
- **Install prompt**: install button memanfaatkan event `beforeinstallprompt` dan disembunyikan pada mode `standalone`.

Agar PWA dapat di-install, situs harus diakses melalui HTTPS dan manifest harus valid.

## Struktur Project

```text
plugins/themes/ayarrasuli/
├── AyArrasuliThemePlugin.php   # Class plugin, theme options, dan registrasi asset
├── index.php                   # Entry point plugin
├── version.xml                 # Metadata plugin
├── package.json                # Dependency dan script build
├── vite.config.js              # Konfigurasi Vite
├── tailwind.config.js          # Design token Tailwind
├── postcss.config.js
├── locale/
│   ├── en/locale.po
│   ├── en_US/locale.po
│   └── id/locale.po
├── resources/
│   ├── src/                    # Source CSS dan JavaScript
│   ├── dist/                   # Build output (dipakai OJS)
│   ├── fonts/                  # Font lokal
│   ├── images/                 # Motif dan ornament
│   └── pwa/                    # Manifest, service worker, icon
├── scripts/
│   └── check-no-cdn.mjs        # Audit referensi CDN
└── templates/
    └── frontend/
        ├── components/
        ├── objects/
        └── pages/
```

Direktori `plan/` dan `.skill/` berisi referensi desain lokal dan tidak disertakan dalam distribusi (diabaikan melalui `.gitignore`).

## Troubleshooting

| Gejala | Penyebab dan solusi |
|---|---|
| Perubahan tampilan tidak muncul | Jalankan `npm run build`, lalu clear cache browser. |
| Tema tidak terdeteksi | Pastikan folder bernama `ayarrasuli` dan `version.xml` sesuai. |
| Install button PWA tidak muncul | Situs harus HTTPS, `enablePwa` dan `showInstallButton` aktif, serta browser mendukung `beforeinstallprompt`. |
| Service worker tidak terdaftar | Periksa HTTPS, scope `sw.php`, dan console browser. |
| Audit CDN gagal | Hapus referensi eksternal yang dilaporkan `npm run check`. |
| Asset 404 setelah deploy | Pastikan `resources/dist/` ikut ter-upload dan permission baca benar. |

## License dan Credits

**Developer tema:** Abdul Yamin, S.Pd., M.Kom

- Kode tema: `UNLICENSED` sesuai `package.json`. Penambahan file `LICENSE` diperlukan bila tema akan didistribusikan ulang.
- Font Plus Jakarta Sans, Inter, dan Amiri: SIL Open Font License (OFL).
- Boxicons: MIT License.
- SweetAlert2: MIT License.

Dokumentasi resmi PKP yang relevan:

- [PKP Theming Guide](https://docs.pkp.sfu.ca/pkp-theming-guide/en/)
- [OJS 3.5 Documentation](https://docs.pkp.sfu.ca/learning-ojs/3.5/en/)
