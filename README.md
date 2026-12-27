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
5. [Plugin yang Digunakan Tema Ini](#plugin-yang-digunakan-tema-ini)
6. [Instalasi](#instalasi)
7. [Build dan Development](#build-dan-development)
8. [Theme Options](#theme-options)
9. [PWA](#pwa)
10. [Struktur Project](#struktur-project)
11. [Troubleshooting](#troubleshooting)
12. [License dan Credits](#license-dan-credits)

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

---

## Plugin yang Digunakan Tema Ini

Tema ini **tidak bergantung secara hard-code pada plugin eksternal mana pun** — tanpa plugin di bawah ini, tema tetap berfungsi. Daftar ini mencatat plugin yang output atau markup-nya dirender dan distyling tema, beserta cara pakainya di OJS.

Label status yang dipakai pada tiap entri:

- **Distyling tema** — markup plugin menerima CSS khusus dari tema.
- **Hook generik** — tema hanya menyediakan slot hook standar OJS (dan styling wrapper umum bila ada).
- **Teramati runtime** — terbukti jalan di situs ini, tetapi tanpa referensi spesifik di kode tema.
- **Direncanakan** — belum terpasang/terkonfigurasi saat bagian ini ditulis.

Panduan umum untuk semua plugin:

- **Install** hanya bisa dilakukan Site Admin: lewat Plugin Gallery, atau *Settings → Website → Plugins → Upload a New Plugin* (file zip/tar.gz).
- **Aktifkan per jurnal** di *Settings → Website → Plugins → Installed Plugins* (toggle pada baris plugin). Setting khusus plugin dibuka lewat ikon gear pada baris yang sama, bila plugin menyediakan.
- **Plugin blok sidebar** ditempatkan dan diurutkan di *Settings → Website → Appearance → Setup → Sidebar*.

### A. Blok Sidebar yang Distyling Tema

Blok-blok ini ter-render di dalam wrapper `.ay-sidebar-ojs-blocks` (`templates/frontend/components/sidebar.tpl`) dan distyling tema sebagai kartu maroon accent (selector `.ay-sidebar-ojs-blocks .pkp_block` di `resources/src/css/app.css`), selaras dengan card sidebar custom tema.

#### A1. Information Block — Distyling tema

- **Jenis/lokasi:** bawaan OJS, `plugins/blocks/information`.
- **Fungsi:** link informasi *For Readers*, *For Authors*, dan *For Librarians* di sidebar.
- **Cara pakai di OJS:**
  1. Aktifkan **Information** pada daftar plugin *Block*.
  2. Isi teks informasi pembaca, penulis, dan pustakawan pada pengaturan jurnal — tiap link hanya muncul bila teksnya terisi.
  3. Tempatkan dan urutkan blok di *Appearance → Setup → Sidebar*.
- **Integrasi dengan tema:** link dirender sebagai baris kotak (boxed rows) palet gelap dengan penanda belah ketupat dan chevron emas (selector `.block_information`).

#### A2. Make a Submission — Distyling tema

- **Jenis/lokasi:** bawaan OJS, `plugins/blocks/makeSubmission`.
- **Fungsi:** tombol menuju halaman penyerahan naskah dari sidebar.
- **Cara pakai di OJS:**
  1. Aktifkan blok **Make a Submission**.
  2. Pastikan jurnal menerima penyerahan naskah pada pengaturan jurnal.
  3. Tempatkan blok di *Appearance → Setup → Sidebar*.
- **Integrasi dengan tema:** link `.block_make_submission_link` distyling sebagai tombol glossy gold penuh; heading untuk screen reader tetap tidak ditampilkan secara visual.

#### A3. Web Feed — Distyling tema

- **Jenis/lokasi:** blok Web Feed bawaan OJS (class `block_web_feed`).
- **Fungsi:** link feed Atom/RSS publikasi terbaru.
- **Cara pakai di OJS:**
  1. Aktifkan blok **Web Feed** (dan plugin Web Feed generik agar URL feed tersedia).
  2. Tempatkan blok di *Appearance → Setup → Sidebar*.
- **Integrasi dengan tema:** ikon feed tampil sebagai grid 3 sel sama lebar (selector `.block_web_feed`).

#### A4. Blok sidebar OJS lainnya (generik) — Distyling tema

- Semua blok `.pkp_block` lain di dalam wrapper `.ay-sidebar-ojs-blocks` otomatis menerima kartu maroon, judul, dan konten yang sama. Elemen `<select>` di dalamnya (misalnya blok Language bila kelak ditambahkan ke sidebar) ikut distyling full-width setinggi 44px.
- **Cara pakai di OJS:** aktifkan bloknya, lalu tempatkan di *Appearance → Setup → Sidebar*. Tidak ada konfigurasi khusus dari tema.

#### A5. Visitor Map (OJSBR) — Direncanakan

- **Jenis/lokasi:** plugin eksternal `plugins/blocks/visitorMap`, lisensi GPL-3.0, khusus OJS 3.5 (branch `stable-3_5_0`). **Status: direncanakan** — file rilis sudah diunduh pengelola, belum terpasang/terkonfigurasi saat bagian ini ditulis.
- **Fungsi:** blok sidebar berisi peta dunia asal akses jurnal, total akses, jumlah negara, dan negara dengan akses terbanyak. Data berasal dari statistik geografi bawaan OJS — tanpa script tracking dan tanpa layanan pihak ketiga.
- **Cara pakai di OJS:**
  1. **Prasyarat:** aktifkan statistik geografi di *Administration → Site Settings → Statistics → Geographical Statistics* (level negara), dan pastikan scheduled tasks (cron/acron) berjalan. Hanya akses yang tercatat saat geografi aktif yang memiliki negara; agregasi plugin berjalan hingga data kemarin.
  2. **Install:** via Plugin Gallery bila tersedia, *Upload a New Plugin*, atau ekstrak rilis ke `plugins/blocks/visitorMap/` — jangan ubah nama folder, dan jangan dicampur dengan plugin berbayar lain yang bernama folder sama.
  3. **Aktifkan** blok **Visitor Map**, lalu tempatkan di *Appearance → Setup → Sidebar*.
  4. **Atur** lewat gear setting plugin: jumlah hari atau tanggal mulai, hitung akses unik/semua, filter anti-scraper, negara yang dikecualikan, judul blok per bahasa, jumlah negara yang ditampilkan, dan warna peta.
  5. Bila data geografi kosong, blok tidak tampil untuk pembaca (pengelola melihat alasannya).
- **Integrasi dengan tema:** direncanakan menerima kartu maroon yang sama melalui rule generik `.pkp_block`; penyesuaian khusus peta (latar terang di balik SVG peta, daftar negara) ditambahkan saat plugin aktif.
- **Rollback:** keluarkan blok dari sidebar Appearance, nonaktifkan, atau uninstall lewat UI.
- **Tautan:** repo <https://github.com/OJSBR/visitorMap>, unduhan langsung rilis 5.0.0.0 <https://github.com/OJSBR/visitorMap/releases/download/5.0.0.0/visitorMap-5.0.0.0.tar.gz>.

### B. Output Artikel via Hook Generik

#### B1. Citation Style Language — Distyling tema (markup hook)

- **Jenis/lokasi:** bawaan OJS, `plugins/generic/citationStyleLanguage`.
- **Fungsi:** format sitasi “How to Cite” beserta format unduhan (mis. RIS/BibTeX) pada halaman artikel.
- **Cara pakai di OJS:**
  1. Aktifkan plugin pada *Installed Plugins*.
  2. Buka gear setting plugin dan pilih format sitasi serta format unduhan yang ditawarkan ke pembaca.
  3. Format terpilih otomatis muncul pada halaman artikel.
- **Integrasi dengan tema:** output sitasi masuk melalui hook `Templates::Article::Details` dan dibungkus `.ay-article-hooked`, lalu distyling tema (daftar format, tombol, dan unduhan). Modal salin-sitasi milik tema sendiri dan independen dari plugin ini.
- **Catatan:** plugin lain mana pun yang mengisi hook `Templates::Article::Details` menerima styling wrapper yang sama.

### C. Teramati Runtime di Situs (bukan dependensi kode tema)

Entri berikut terbukti jalan pada instalasi jurnal ini lewat slot hook standar yang tema sediakan, tetapi tidak memiliki referensi spesifik di kode tema. Keduanya opsional — tidak adanya plugin ini tidak memengaruhi tema.

#### C1. Recommend by Similarity — Hook generik

- **Jenis/lokasi:** bawaan OJS, `plugins/generic/recommendBySimilarity`.
- **Fungsi:** section “Similar Articles” di bawah detail artikel.
- **Cara pakai di OJS:** aktifkan plugin generiknya; tidak memiliki halaman setting. Rekomendasi dibangun dari kata kunci/judul artikel dan hanya muncul bila ada kata kunci serta artikel terbit lain yang mirip.
- **Integrasi dengan tema:** hanya slot hook `Templates::Article::Footer::PageFooter`; tema tidak memberikan styling khusus untuk section ini.

#### C2. PFL Plugin — Hook generik

- **Jenis/lokasi:** `plugins/generic/pflPlugin`.
- **Fungsi:** informasi funding dan identitas penulis terstruktur pada halaman artikel (teramati dari markup yang dirender plugin pada situs ini).
- **Cara pakai di OJS:** aktifkan plugin generiknya; detail setting mengikuti plugin PFL. Tema tidak menambah setting khusus apa pun untuk plugin ini.
- **Integrasi dengan tema:** outputnya masuk melalui hook generik area detail artikel sehingga styling wrapper `.ay-article-hooked` dapat ikut berlaku.

### D. Fitur Inti OJS yang Dirender Tema (bukan plugin)

Agar tidak salah atribusi, hal-hal berikut adalah fitur **inti OJS 3.5** yang ditampilkan tema — bukan plugin terpisah:

- **ORCID:** tema me-override halaman ORCID dan menampilkan ikon melalui variabel host (`$orcidEnabled`, `$orcidIcon`); registrasi ORCID di-skip bila fitur tidak aktif.
- **DOI dan badge lisensi CC:** tema menampilkan resolusi DOI dan badge Creative Commons dari variabel host.
- **Navigation menu:** menu `primary` dan `user`, plus area khusus tema `arrasuliSidebarActions` dan `arrasuliSidebarIndexing` yang diisi dari *Settings → Website → Setup → Navigation*.
- **Usage statistics dan geografi:** pencatatan view/download bawaan OJS (plugin `usageEvent`, menu *Statistics*, laporan COUNTER R5). Data geografinya menjadi prasyarat Visitor Map (A5) bila kelak dipasang.

### Memperbarui Daftar Ini

Setiap kali plugin baru **dipasang, diaktifkan, dinonaktifkan, dihapus, atau mulai distyling tema**, daftar ini wajib diperbarui dalam sesi/perubahan yang sama:

1. Tambah atau ubah entri plugin tersebut pada kelompok yang tepat (A–D), dengan label status yang benar (*Distyling tema*, *Hook generik*, *Teramati runtime*, atau *Direncanakan*).
2. Isi cara pakai ringkasnya di OJS (aktifkan → setting → penempatan → prasyarat).
3. Cantumkan integrasi temanya sebagai nama file/class/hook — **jangan** memakai nomor baris yang mudah basi.
4. Ubah status entri *Direncanakan* menjadi status aktif begitu plugin benar-benar terpasang, dan sebaliknya bila dihapus.
5. Periksa kembali Daftar Isi dan anchor seksi ini.

Label “wajib” hanya boleh dipakai bila kode tema benar-benar gagal berjalan tanpanya; saat ini **tidak ada** plugin eksternal yang berstatus demikian.

Template entri baru:

```markdown
#### Nama Plugin — [Distyling tema | Hook generik | Teramati runtime | Direncanakan]

- **Jenis/lokasi:** ...
- **Fungsi:** ...
- **Cara pakai di OJS:** ...
- **Integrasi dengan tema:** file/class/hook terkait ...
- **Catatan:** ...
```

---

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
| `footerNote` | Catatan tambahan pada footer. |
| `footerMapEmbed` | Kode embed peta (iframe) di sisi kanan footer. |
| `footerHyperlinks` | Daftar tautan eksternal footer, satu per baris dengan format `Label|https://contoh.org`. |

Kontak footer (Principal Contact & Technical Support Contact) dan email top bar diambil otomatis dari **Settings → Contact** (sistem), bukan opsi tema. Kolom **Information** di footer diambil dari **Settings → Website → Setup → Information** (`readerInformation`, `authorInformation`, `librarianInformation`); tautan hanya tampil jika kontennya terisi.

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
