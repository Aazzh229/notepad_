# Notepad Aii - Aplikasi Catatan Digital

Notepad Aii adalah aplikasi Flutter untuk mencatat dan mengelola catatan digital dengan fitur-fitur lengkap seperti simpan PDF, PIN lock, recycle bin, dan banyak lagi.

## 🎯 Fitur Utama

### 1. **Manajemen Catatan**
- ✅ Membuat catatan baru dengan judul dan isi
- ✅ Edit catatan yang sudah ada
- ✅ Hapus catatan ke Recycle Bin
- ✅ Hapus permanen catatan
- ✅ Pemulihan catatan dari Recycle Bin

### 2. **Organisasi & Pencarian**
- 🔍 Pencarian catatan berdasarkan judul atau isi
- 📌 Pin catatan penting ke atas
- 🔀 Berbagai opsi pengurutan:
  - Pinned terlebih dahulu
  - Terbaru
  - Terlama
  - Judul A–Z
  - Judul Z–A
- ☑️ Pilih dan hapus/pulihkan beberapa catatan sekaligus

### 3. **Keamanan**
- 🔐 PIN Lock untuk melindungi notebook
- 🔑 Buat, ubah, atau buka lock dengan PIN
- 🛡️ Akses notebook hanya dengan PIN yang benar

### 4. **Export & Penyimpanan**
- 📄 Simpan catatan sebagai PDF
- 📝 Simpan catatan sebagai Word (.doc)
- 📤 Ekspor tersedia untuk setiap catatan individual

### 5. **Recycle Bin**
- 🗑️ Catatan yang dihapus disimpan selama 30 hari
- ⏰ Penghapusan otomatis setelah 30 hari
- 🔄 Pulihkan catatan sebelum 30 hari berakhir
- ⚠️ Indikator hari tersisa untuk catatan yang akan dihapus

### 6. **User Interface**
- 🌓 Mode terang dan gelap
- 📱 Desain responsif dan user-friendly
- 🎨 Theme berwarna dengan aksen biru-teal

## 📖 Cara Menggunakan

### Membuat Catatan Baru
1. Tap tombol **+** (floating action button) di layar utama
2. Masukkan **Judul Catatan**
3. Masukkan **Isi Catatan**
4. Tap tombol **Simpan** untuk menyimpan
5. Jika membatalkan dengan catatan yang belum disimpan, akan ada peringatan

### Mengedit Catatan
1. Tap catatan dari daftar
2. Edit judul dan/atau isi
3. Tap tombol **Simpan**
4. Dialog akan muncul jika ada perubahan belum disimpan

### Mencari Catatan
1. Tap ikon **🔍 Cari** di app bar
2. Ketik kata kunci untuk mencari
3. Hasil pencarian akan ditampilkan secara real-time
4. Tap **X** untuk menutup pencarian

### Mengurutkan Catatan
1. Tap ikon **⬇️ Urutkan** (sort icon) di app bar
2. Pilih opsi pengurutan yang diinginkan:
   - **Pinned terlebih dahulu**: Catatan yang di-pin akan di atas
   - **Terbaru**: Diurutkan dari waktu update terbaru
   - **Terlama**: Diurutkan dari waktu update tertua
   - **Judul A–Z**: Diurutkan alfabetis A ke Z
   - **Judul Z–A**: Diurutkan alfabetis Z ke A

### Mempin Catatan Penting
1. Tap catatan untuk membukanya
2. Ikon **📌** pada catatan menunjukkan status pin
3. Pin akan menggerakkan catatan ke atas (saat menggunakan sort "Pinned terlebih dahulu")

### Menghapus Catatan
1. **Ke Recycle Bin**: Tap catatan, lalu hapus (aman, bisa pulihkan dalam 30 hari)
2. **Permanen**: Buka catatan dari Recycle Bin, tap hapus permanen

### Pulihkan Catatan dari Recycle Bin
1. Tap tab **Recycle Bin** di bottom navigation
2. Tap catatan yang ingin dipulihkan
3. Tap tombol **Pulihkan**
4. Catatan akan kembali ke daftar utama

### Simpan Catatan sebagai PDF/Word
1. Buka catatan (edit/view)
2. Di app bar, tap ikon **📄 (PDF)** atau **📝 (Word)**
3. File akan disimpan di direktori temp device
4. Snackbar akan menampilkan path penyimpanan

### Mengamankan Notebook dengan PIN
1. Tap ikon **🔐 Kunci** di app bar
2. Masukkan PIN (minimal 4 digit)
3. Ulangi PIN untuk konfirmasi
4. Tap **Simpan PIN**
5. Untuk unlock: tap ikon **🔓** dan masukkan PIN

### Mengganti PIN
1. Tap ikon **🔓 (Buka Kunci)** di app bar (saat notebook terkunci)
2. Masukkan PIN saat ini
3. Setelah unlock, tap ikon **🔐 (Kunci)** lagi
4. Masukkan PIN baru
5. Ulangi dan simpan

### Seleksi Banyak Catatan
1. Tekan lama (long press) pada catatan untuk masuk mode seleksi
2. Tap catatan lain untuk menambah/mengurangi dari seleksi
3. Button action muncul di app bar:
   - **Pulihkan** (hanya di Recycle Bin)
   - **Hapus ke Recycle Bin** atau **Hapus Permanen**
4. Tap **X** untuk keluar mode seleksi

### Mengubah Tema
- Aplikasi secara otomatis mengikuti pengaturan sistem device
- Dukung mode terang (light) dan mode gelap (dark)

## 🔒 Catatan Keamanan

- **Default PIN**: `1234` (ubah segera setelah pertama kali buka)
- **Recycle Bin**: Catatan dihapus otomatis setelah 30 hari
- **PDF/Word**: File disimpan di direktori temporary, pastikan download/move ke lokasi aman jika ingin menjaga

## 📋 Struktur Tab

### Tab 1: Catatan
- Menampilkan semua catatan aktif
- Floating Action Button (+) untuk membuat catatan baru
- Opsi search, sort, dan pin

### Tab 2: Recycle Bin
- Menampilkan catatan yang telah dihapus
- Informasi hari tersisa sebelum penghapusan permanen
- Opsi pulihkan atau hapus permanen

## 🎨 Tema & Warna

**Mode Terang:**
- Primary: BlueGrey 900
- Secondary: Teal 700
- Background: #EEF1F3

**Mode Gelap:**
- Primary: BlueGrey 200
- Secondary: Teal 200
- Background: #1E293B
- Surface: #243B53

## ⚙️ Persyaratan Sistem

- Flutter SDK 3.0+
- Dart 3.0+
- Android 5.0+ atau iOS 11.0+
- RAM minimal 2GB

## 📦 Dependensi Utama

- `flutter`: Framework UI
- `path_provider`: Akses direktori file
- `pdf`: Generate file PDF
- `share_plus`: Berbagi file

## 🚀 Instalasi & Menjalankan

```bash
# Clone atau download project
cd notepad_aii

# Install dependencies
flutter pub get

# Run aplikasi
flutter run

# Run di Chrome (web)
flutter run -d chrome
```

## 💡 Tips & Trik

1. **Backup catatan**: Export penting sebagai PDF/Word secara berkala
2. **Gunakan PIN**: Lindungi catatan pribadi dengan PIN lock
3. **Organize dengan pin**: Pin catatan penting agar mudah ditemukan
4. **Search powerful**: Pencarian bekerja di judul dan isi catatan
5. **30-day safety net**: Recycle bin memberi waktu 30 hari sebelum penghapusan permanen

## 📝 Catatan Pengembangan

- Versi 1.0
- Build pada: 2026
- Status: Stabil

## 📧 Kontak & Support

Untuk pertanyaan atau saran, silakan hubungi tim pengembang.

---

**Selamat menggunakan Notepad Aii! 📝✨**
