# Flutter Login App dengan API CodeIgniter

Aplikasi Flutter untuk login yang terintegrasi dengan API CodeIgniter.

## 🚀 Fitur

- ✅ Login dengan validasi API CodeIgniter
- ✅ Register/Tambah user baru
- ✅ Tampilan modern dan responsif
- ✅ Validasi form real-time
- ✅ Loading state dan error handling
- ✅ Demo credentials untuk testing
- ✅ Dashboard dengan informasi user
- ✅ Logout dengan konfirmasi
- ✅ Pemilihan level user (User/Admin)

## 📋 Prerequisites

- Flutter SDK (versi 3.9.0 atau lebih tinggi)
- CodeIgniter API server berjalan di `http://localhost/project_ci_api/`
- Web browser atau emulator untuk testing

## 🛠️ Instalasi

1. **Clone atau download project ini**

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Pastikan API CodeIgniter berjalan:**
   - Server harus berjalan di `http://localhost/project_ci_api/`
   - Endpoint API: `http://localhost/project_ci_api/index.php/api/users`

4. **Jalankan aplikasi:**
   ```bash
   flutter run
   ```

## 🔑 Demo Credentials

Gunakan salah satu dari credentials berikut untuk login:

| Email | Password | Nama | Level |
|-------|----------|------|-------|
| nabil@example.com | 123 | Nabil | 1 |
| dimas@example.com | 123 | Dimas | 2 |
| bagus@example.com | 123 | Bagus | 1 |
| pandi@example.com | 123 | Pandi | 2 |
| melan@example.com | 123 | Melan | 1 |

## 📱 Cara Penggunaan

### Login
1. **Buka aplikasi** - Aplikasi akan menampilkan halaman login
2. **Isi form login** - Masukkan email dan password
3. **Klik "Masuk"** - Aplikasi akan memvalidasi dengan API CodeIgniter
4. **Dashboard** - Setelah login berhasil, Anda akan diarahkan ke dashboard
5. **Logout** - Klik tombol logout di dashboard untuk keluar

### Register User Baru
1. **Klik "Daftar di sini"** - Di halaman login
2. **Isi form registrasi** - Masukkan username, nama lengkap, email, password, dan pilih level
3. **Klik "Daftar"** - Data akan dikirim ke API CodeIgniter
4. **Login** - Setelah berhasil, kembali ke halaman login dan login dengan akun baru

## 🏗️ Struktur Project

```
lib/
├── main.dart              # Entry point aplikasi
├── login.dart             # Halaman login
├── register.dart          # Halaman registrasi
├── home.dart              # Halaman dashboard
├── style/
│   └── style.dart         # Konfigurasi tema
├── helper/
│   └── helper.dart        # Fungsi utility
└── service/
    └── service.dart       # API services
```

## 🔧 Konfigurasi API

API endpoint dapat diubah di file `lib/service/service.dart`:

```dart
static const String baseUrl = 'http://localhost/project_ci_api/index.php/api';
```

### Endpoint yang Digunakan:

1. **GET Users:** `http://localhost/project_ci_api/index.php/api/users`
   - Untuk mengambil data semua users (login validation)

2. **POST Create User:** `http://localhost/project_ci_api/index.php/api/create_user`
   - Untuk registrasi user baru
   - Body: `{"username", "password", "name", "level", "email"}`

## 📊 Response API

Aplikasi mengharapkan response API dalam format:

```json
{
  "status": "berhasil_cuy",
  "message": "Data users berhasil diambil",
  "data": [
    {
      "iduser": "1",
      "username": "nabil",
      "password": "123",
      "name": "Nabil",
      "level": "1",
      "email": "nabil@example.com"
    }
  ]
}
```

## 🎨 Tema

Aplikasi menggunakan tema custom dengan:
- **Primary Color:** #8B0000 (Merah gelap)
- **Secondary Color:** #444444 (Abu gelap)
- **Font:** Poppins
- **Design:** Material Design

## 🐛 Troubleshooting

### Error "Connection refused"
- Pastikan API CodeIgniter berjalan di localhost
- Periksa URL API di `service.dart`

### Error "Invalid credentials"
- Gunakan demo credentials yang tersedia
- Pastikan format email benar

### Aplikasi tidak bisa dijalankan
- Jalankan `flutter clean` dan `flutter pub get`
- Pastikan Flutter SDK terinstall dengan benar

## 📝 Changelog

### v1.1.0
- ✅ Fitur registrasi user baru
- ✅ Integrasi dengan endpoint create_user
- ✅ Pemilihan level user (User/Admin)
- ✅ Validasi form yang lengkap

### v1.0.0
- ✅ Integrasi dengan API CodeIgniter
- ✅ Login dengan validasi real-time
- ✅ Dashboard dengan informasi user
- ✅ Demo credentials untuk testing
- ✅ Error handling yang user-friendly

## 👨‍💻 Developer

Dibuat dengan ❤️ menggunakan Flutter dan CodeIgniter API.

## 📄 License

Project ini dibuat untuk keperluan pembelajaran dan development.