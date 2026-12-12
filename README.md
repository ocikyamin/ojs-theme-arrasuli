# Tema AY Ar-Rasuli

Tema kustom [Open Journal Systems](https://pkp.sfu.ca/software/ojs/) 3.5 untuk jurnal **AR-RASULI: Jurnal Kajian Tarbiyah Islamiyah**. Dirancang mobile-first, siap PWA, dan seluruh aset dimuat lokal tanpa CDN.

| | |
|---|---|
| **Pengembang** | Abdul Yamin, S.Pd., M.Kom |
| **Versi** | 0.1.0.0 |
| **Kompatibilitas** | OJS 3.5.x |
| **Kategori** | `plugins.themes` |

---

## Daftar Isi

1. [Deskripsi](#deskripsi)
2. [Fitur](#fitur)
3. [Stack Teknologi](#stack-teknologi)
4. [Persyaratan](#persyaratan)
5. [Instalasi](#instalasi)
6. [Pengembangan Aset](#pengembangan-aset)
7. [Pengaturan Tema](#pengaturan-tema)
8. [PWA](#pwa)
9. [Struktur Proyek](#struktur-proyek)
10. [Troubleshooting](#troubleshooting)
11. [Lisensi dan Kredit](#lisensi-dan-kredit)

---

## Deskripsi

Tema AY Ar-Rasuli mengusung identitas akademik bernuansa *royal* dengan palet maroon dan gold, tipografi Plus Jakarta Sans, Inter, dan Amiri, serta motif geometris Rub el Hizb. Tema meng-override 44 template frontend OJS (komponen, objek, dan halaman) tanpa mengubah alur inti OJS seperti submission, login, registrasi, pencarian, dan unduhan galley.

Nama tampilan dan deskripsi tema diambil dari locale:

```
plugins.themes.ayarrasuli.name
plugins.themes.ayarrasuli.description
```

Tersedia dalam bahasa Indonesia (`id`), Inggris (`en`), dan `en_US`.

## Fitur

- **Desain royal maroon/gold** dengan aksen Arab opsional pada hero dan navbar.
- **Mode warna light, dark, dan system** dengan persistensi `localStorage` dan class `dark`.
- **Homepage dinamis**: hero, pencarian, strip metrik (DOI, indeksasi, waktu review, ISSN), edisi terkini, daftar artikel, pengumuman, dan sidebar.
- **Halaman artikel**: tab abstrak, metadata, galley/PDF, serta modal sitasi dengan tombol salin.
- **PWA lokal**: manifest dan service worker yang disajikan melalui endpoint PHP, plus tombol install.
- **Admin-manageable**: seluruh teks utama dapat diubah lewat Theme Options tanpa menyentuh kode.
- **Menu area khusus tema**: `arrasuliFooter` dan `arrasuliQuickLinks`.
- **Mobile-first dan aksesibel**: target sentuh minimal 44px, focus state, skip link, dan dukungan `prefers-reduced-motion`.
- **Tanpa CDN**: font, ikon, CSS, dan JavaScript dibundel dari dependensi lokal.

## Stack Teknologi

| Lapisan | Teknologi |
|---|---|
| Plugin | PHP, `PKP\plugins\ThemePlugin` |
| Template | Smarty (OJS 3.5) |
| Build | Vite 8, PostCSS, Autoprefixer |
| Styling | Tailwind CSS 3 |
| Interaksi | Vue 3, SweetAlert2 |
| Ikon | Boxicons |
| Font | `@fontsource` untuk Plus Jakarta Sans, Inter, dan Amiri |
| PWA | Web App Manifest dan Service Worker |

## Persyaratan

| Kebutuhan | Versi |
|---|---|
| OJS | 3.5.x |
| PHP | 8.1+ |
| Node.js | 20.19+ atau 22.12+ (khusus build aset) |
| npm | 10+ |
| HTTPS | Wajib untuk aktivasi PWA |

Node.js dan npm hanya diperlukan saat mengubah atau membangun ulang aset. Runtime OJS tetap berjalan dengan PHP/Smarty.

## Instalasi

### Melalui Plugin Gallery

Apabila tema tersedia di Plugin Gallery OJS:

1. Buka **Settings → Website → Plugins → Plugin Gallery**.
2. Cari **AY Ar-Rasuli**, lalu klik **Install**.
3. Aktifkan tema pada halaman **Plugins**.

### Instalasi Manual

1. Unduh rilis atau salin direktori tema ke instalasi OJS:

   ```text
   {OJS_ROOT}/plugins/themes/ayarrasuli/
   ```

2. Pastikan folder rilis sudah dibangun sehingga berisi:

   ```text
   resources/dist/theme.js
   resources/dist/app.css
   resources/dist/fonts/
   ```

3. Masuk ke area admin OJS dan buka **Settings → Website → Plugins**.
4. Aktifkan **AY Ar-Rasuli Theme**.
5. Buka **Settings → Website → Appearance**, pilih **AY Ar-Rasuli Theme**, lalu simpan.
6. Sesuaikan konten melalui Theme Options (lihat [Pengaturan Tema](#pengaturan-tema)).

> Catatan: nama direktori harus alfanumerik. Gunakan `ayarrasuli`; nama dengan tanda hubung seperti `ay-arrasuli` ditolak oleh `PluginRegistry` OJS.

## Pengembangan Aset

Aset tema dibangun dari `resources/src/` ke `resources/dist/`. Jangan mengedit isi `resources/dist/` secara manual karena akan tertimpa saat build berikutnya.

### Persiapan

```bash
cd plugins/themes/ayarrasuli
npm install
```

### Perintah

| Perintah | Fungsi |
|---|---|
| `npm run dev` | Build mode pengembangan dengan `vite build --watch`. |
| `npm run build` | Build produksi ke `resources/dist/`. |
| `npm run check` | Audit referensi CDN/HTTP eksternal pada source, template, dan PWA. |

### Keluaran Build

```text
resources/dist/
├── app.css      # Tailwind + token desain + @font-face
├── theme.js     # Bundle IIFE (Vue, SweetAlert2, logika tema)
└── fonts/       # Font dan ikon lokal
```

Selalu jalankan build produksi dan `npm run check` sebelum merilis:

```bash
npm run build
npm run check
```

## Pengaturan Tema

Semua opsi didefinisikan melalui `AyArrasuliThemePlugin::init()` menggunakan `addOption()` dan muncul di **Settings → Website → Appearance** saat tema aktif. Opsi yang dikosongkan akan memakai locale atau data konteks jurnal sebagai fallback.

### Identitas dan Hero

| Opsi | Deskripsi |
|---|---|
| `defaultColorMode` | Mode warna awal: `light`, `dark`, atau `system`. |
| `showHero` | Tampilkan atau sembunyikan hero beranda. |
| `heroTagline` | Label singkat di atas judul hero. |
| `heroTitle` | Judul utama hero. |
| `heroSubtitle` | Teks pendukung di bawah judul. |
| `heroBadgeLabel` | Teks badge di atas hero. |
| `heroArabicTitle` | Aksen judul berbahasa Arab. |
| `brandArabicAccent` | Aksen Arab di samping nama jurnal pada navbar. |
| `showHeroSearch` | Tampilkan form pencarian pada hero. |
| `showHeroMetrics` | Tampilkan strip metrik pada hero. |
| `heroDoiPrefix` | Prefiks DOI, misalnya `10.12345`. |
| `heroIndexing` | Teks indeksasi, misalnya `SINTA, Garuda, Google Scholar`. |
| `heroReviewTime` | Informasi waktu review, misalnya `4-6 Minggu`. |

### Call to Action

| Opsi | Deskripsi |
|---|---|
| `primaryCtaLabel` | Label tombol utama. |
| `primaryCtaUrl` | URL tombol utama. |
| `secondaryCtaLabel` | Label tombol sekunder. |
| `secondaryCtaUrl` | URL tombol sekunder. |

### Beranda dan PWA

| Opsi | Deskripsi |
|---|---|
| `showAnnouncements` | Tampilkan bagian pengumuman di beranda. |
| `enablePwa` | Aktifkan manifest, service worker, dan dukungan install. |
| `showInstallButton` | Tampilkan tombol install aplikasi saat browser mendukung. |

### Footer

| Opsi | Deskripsi |
|---|---|
| `footerAddress` | Alamat pada footer. |
| `footerEmail` | Email kontak. |
| `footerPhone` | Nomor telepon. |
| `footerNote` | Catatan tambahan pada footer. |

### Menu Area

Area navigasi didaftarkan melalui `addMenuArea()` dan diisi dari **Settings → Website → Setup → Navigation**:

| Area | Kegunaan |
|---|---|
| `primary` | Navigasi utama. |
| `user` | Menu pengguna. |
| `arrasuliFooter` | Tautan pada footer. |
| `arrasuliQuickLinks` | Tautan cepat footer. |

## PWA

Dukungan PWA diaktifkan melalui opsi `enablePwa` dan hanya dimuat saat tema aktif.

- **Manifest**: `resources/pwa/manifest.php` mengirim `application/manifest+json` dengan `start_url`, `scope`, nama jurnal, dan ikon lokal 192/512.
- **Service Worker**: `resources/pwa/sw.php` mengirim `Service-Worker-Allowed` lalu memuat `resources/pwa/sw.js`.
- **Registrasi**: `main.js` mendaftarkan service worker hanya pada HTTPS (atau `localhost`) dan saat konfigurasi `swUrl` tersedia.
- **Strategi cache**: navigasi HTML menggunakan *network-first*; aset statis menggunakan *cache-first* dengan pembaruan latar. Request non-GET serta rute `login`, `submissions`, `management`, `dashboard`, `admin`, dan `api` tidak di-cache.
- **Install prompt**: tombol install memanfaatkan event `beforeinstallprompt` dan disembunyikan pada mode `standalone`.

Agar PWA dapat dipasang, situs harus diakses melalui HTTPS dan manifest harus valid.

## Struktur Proyek

```text
plugins/themes/ayarrasuli/
├── AyArrasuliThemePlugin.php   # Kelas plugin, opsi, dan registrasi aset
├── index.php                   # Entry point plugin
├── version.xml                 # Metadata plugin
├── package.json                # Dependensi dan skrip build
├── vite.config.js              # Konfigurasi Vite
├── tailwind.config.js          # Token desain Tailwind
├── postcss.config.js
├── locale/
│   ├── en/locale.po
│   ├── en_US/locale.po
│   └── id/locale.po
├── resources/
│   ├── src/                    # Sumber CSS dan JavaScript
│   ├── dist/                   # Hasil build (dipakai OJS)
│   ├── fonts/                  # Font lokal
│   ├── images/                 # Motif dan ornament
│   └── pwa/                    # Manifest, service worker, ikon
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
| Perubahan tampilan tidak muncul | Jalankan `npm run build`, lalu kosongkan cache browser. |
| Tema tidak terdeteksi | Pastikan folder bernama `ayarrasuli` dan `version.xml` sesuai. |
| Tombol install PWA tidak muncul | Situs harus HTTPS, `enablePwa` dan `showInstallButton` aktif, serta browser mendukung `beforeinstallprompt`. |
| Service worker tidak terdaftar | Periksa HTTPS, scope `sw.php`, dan konsol browser. |
| Audit CDN gagal | Hapus referensi eksternal yang dilaporkan `npm run check`. |
| Aset 404 setelah deploy | Pastikan `resources/dist/` ikut terunggah dan izin baca benar. |

## Lisensi dan Kredit

**Pengembang tema:** Abdul Yamin, S.Pd., M.Kom

- Kode tema: `UNLICENSED` sesuai `package.json`. Penambahan berkas `LICENSE` diperlukan bila tema akan didistribusikan ulang.
- Font Plus Jakarta Sans, Inter, dan Amiri: SIL Open Font License (OFL).
- Boxicons: MIT License.
- SweetAlert2: MIT License.

Dokumentasi resmi PKP yang relevan:

- [PKP Theming Guide](https://docs.pkp.sfu.ca/pkp-theming-guide/en/)
- [OJS 3.5 Documentation](https://docs.pkp.sfu.ca/learning-ojs/3.5/en/)
