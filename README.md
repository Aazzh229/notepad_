# 📝 Notepad Aii - Aplikasi Catatan Digital

Notepad Aii adalah aplikasi Flutter modern untuk mencatat dan mengelola catatan digital dengan fitur-fitur lengkap seperti simpan PDF/Word, PIN lock, recycle bin 30 hari, pencarian, pengurutan, dan banyak lagi.

![Status](https://img.shields.io/badge/Status-Stable-brightgreen)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Fitur Unggulan

### 📌 Manajemen Catatan
- Buat, edit, dan hapus catatan dengan mudah
- Pin catatan penting untuk akses cepat
- Seleksi banyak catatan sekaligus untuk operasi bulk

### 🔍 Pencarian & Pengurutan
- Pencarian real-time berdasarkan judul atau isi
- 5 opsi pengurutan:
  - Pinned terlebih dahulu (default)
  - Terbaru
  - Terlama
  - Judul A–Z
  - Judul Z–A

### 🔐 Keamanan
- PIN Lock untuk melindungi seluruh notebook
- Ubah PIN kapan saja
- Akses hanya dengan PIN yang benar

### 📤 Export Catatan
- Simpan catatan sebagai **PDF**
- Simpan catatan sebagai **Word** (.doc)
- Export per catatan dengan nama file otomatis dari judul

### 🗑️ Recycle Bin Cerdas
- Catatan dihapus disimpan 30 hari
- Pulihkan catatan kapan saja dalam periode 30 hari
- Penghapusan otomatis setelah 30 hari
- Indikator hari tersisa untuk catatan yang akan dihapus

### 🌓 Tema Dinamis
- Mode terang dan gelap
- Mengikuti pengaturan sistem device
- Warna yang dirancang untuk kenyamanan mata

## 🚀 Quick Start

### Instalasi
```bash
# Clone/download project
cd notepad_aii

# Install dependencies
flutter pub get

# Jalankan aplikasi
flutter run

# Atau di Chrome (web)
flutter run -d chrome
```

### Penggunaan Dasar
1. **Membuat catatan**: Tap tombol **+** → Isi judul & isi → Tap **Simpan**
2. **Mencari**: Tap ikon **🔍** → Ketik kata kunci
3. **Mengamankan**: Tap ikon **🔐** → Masukkan PIN → Konfirmasi
4. **Export PDF**: Buka catatan → Tap ikon **📄**
5. **Recycle Bin**: Tab kedua → Pulihkan atau hapus permanen

## 📚 Dokumentasi

Untuk panduan lengkap tentang fitur dan cara penggunaan, baca:
- **[README_USAGE.md](README_USAGE.md)** - Panduan penggunaan aplikasi lengkap

## 🎯 Fitur Teknis

| Fitur | Status | Deskripsi |
|-------|--------|-----------|
| CRUD Catatan | ✅ | Buat, baca, edit, hapus |
| Pencarian | ✅ | Search real-time by title/body |
| Pengurutan | ✅ | 5 opsi sort berbeda |
| PIN Lock | ✅ | Keamanan dengan PIN |
| PDF Export | ✅ | Export catatan ke PDF |
| Word Export | ✅ | Export catatan ke Word |
| Recycle Bin | ✅ | Soft delete dengan recovery 30 hari |
| Pin Catatan | ✅ | Pin/unpin catatan penting |
| Bulk Select | ✅ | Pilih banyak catatan sekaligus |
| Dark Mode | ✅ | Tema gelap otomatis |
| Warning Dialog | ✅ | Pertanyaan saat ada unsaved changes |

## 📁 Struktur Proyek

```
notepad_aii/
├── lib/
│   ├── main.dart                 # Entry point & theme
│   ├── notebook_home_page.dart   # Halaman utama
│   ├── models/
│   │   └── notebook_note.dart    # Model data catatan
│   └── pages/
│       ├── note_editor_page.dart # Halaman editor catatan
│       └── notes_page.dart       # Widget list catatan
├── pubspec.yaml                  # Dependencies
├── README.md                      # File ini
└── README_USAGE.md              # Panduan penggunaan detail
```

## 🛠️ Teknologi yang Digunakan

- **Framework**: Flutter 3.0+
- **Language**: Dart 3.0+
- **State Management**: StatefulWidget
- **PDF Generation**: package:pdf
- **File Access**: package:path_provider
- **File Sharing**: package:share_plus

## ⚙️ Persyaratan Sistem

| Requirement | Versi Minimum |
|------------|--------------|
| Flutter | 3.0.0 |
| Dart | 3.0.0 |
| Android | 5.0 (API 21) |
| iOS | 11.0 |
| RAM | 2GB |

## 🎨 Desain & UX

- **Design System**: Material Design 3
- **Color Scheme**: 
  - Light Mode: BlueGrey + Teal
  - Dark Mode: BlueGrey + Teal (adjusted)
- **Typography**: Georgia font family
- **Responsiveness**: Optimized untuk semua ukuran layar

## 📋 Changelog

### Version 1.0 (2026)
- ✅ Initial Release
- ✅ All core features implemented
- ✅ Stable and production-ready

## 🔒 Catatan Keamanan

- Default PIN: `1234` - Ubah segera setelah first launch
- PDF/Word files disimpan di temp directory - backup secara berkala
- Recycle Bin memberikan safety net 30 hari
- Tidak ada sinkronisasi cloud (data lokal saja)

## 💡 Tips Penggunaan

1. **Backup Penting**: Export catatan penting ke PDF/Word secara berkala
2. **Gunakan PIN**: Lindungi catatan pribadi dengan PIN lock
3. **Pin Favorit**: Pin catatan yang sering dibuka
4. **Search Power**: Cari berdasarkan kata dalam isi catatan
5. **Trust Safety Net**: 30 hari recycle bin adalah backup terakhir

## 🐛 Troubleshooting

### Tombol tidak terlihat
- Pastikan menggunakan tema yang appropriate
- Clear cache: `flutter clean`

### Catatan tidak tersimpan
- Pastikan ada storage permission
- Check available storage space

### PDF/Word tidak tersimpan
- Verifikasi write permission ke temp directory
- Try clearing temp files

## 📝 Lisensi

MIT License - Bebas digunakan untuk keperluan pribadi dan komersial

## 👨‍💻 Kontribusi

Kontribusi dan feedback sangat diterima. Silakan:
1. Fork repository
2. Buat branch fitur baru
3. Commit perubahan
4. Push ke branch
5. Buat Pull Request

## 📞 Kontak & Support

Untuk pertanyaan, saran, atau laporan bug, silakan buat issue atau hubungi tim pengembang.

---

**Dibuat dengan ❤️ menggunakan Flutter**

Selamat menggunakan **Notepad Aii**! Semoga aplikasi ini membantu Anda mengelola catatan dengan lebih baik. 📝✨
