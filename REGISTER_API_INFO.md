# Register API Information

## 📝 Format Data yang Dikirim

### Endpoint
```
POST http://localhost/project_ci_api/index.php/api/create_user
```

### Content-Type
```
application/x-www-form-urlencoded
```

### Data Format (Form Data)
```
username: usernamebaru
password: password123
name: Nama Lengkap
level: user
email: email@example.com
```

## ⚠️ PENTING - Tanpa Hash/Enkripsi

**Password dikirim dalam bentuk PLAIN TEXT (tanpa hash/enkripsi)**

Ini karena server CodeIgniter tidak menggunakan database dan tidak menggunakan hash untuk password. Data dikirim langsung tanpa proses enkripsi apapun.

## 🔧 Implementasi di Flutter

### Service Code (`lib/service/service.dart`)

```dart
static Future<Map<String, dynamic>> register(
  String username,
  String password,
  String name,
  String email,
  String level,
) async {
  try {
    // Kirim data sebagai form data (application/x-www-form-urlencoded)
    // Password dikirim plain text tanpa hash
    final response = await http.post(
      Uri.parse('$baseUrl/create_user'),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'username': username,
        'password': password, // Plain text password, no hash
        'name': name,
        'level': level,
        'email': email,
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final result = jsonDecode(response.body);
      return {
        'success': true,
        'message': result['message'] ?? 'Registrasi berhasil!',
        'data': result,
      };
    } else {
      return {
        'success': false,
        'message': 'Registrasi gagal: ${response.statusCode}',
      };
    }
  } catch (e) {
    return {
      'success': false,
      'message': 'Terjadi kesalahan: ${e.toString()}',
    };
  }
}
```

## 📊 Expected Response

### Success Response (200/201)
```json
{
  "status": "success",
  "message": "User berhasil ditambahkan",
  "data": {
    "username": "usernamebaru",
    "email": "email@example.com"
  }
}
```

### Error Response (400/500)
```json
{
  "status": "error",
  "message": "Error message here"
}
```

## 🚀 Cara Testing

### 1. Dari Flutter App
1. Buka aplikasi
2. Klik "Daftar di sini"
3. Isi form:
   - Username: test123
   - Nama: Test User
   - Email: test@example.com
   - Password: 123456
   - Level: User (Level 1)
4. Klik "Daftar"
5. Check console untuk debug info

### 2. Manual Testing dengan Curl
```bash
curl -X POST http://localhost/project_ci_api/index.php/api/create_user \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=testuser&password=123456&name=Test%20User&level=user&email=test@example.com"
```

### 3. Manual Testing dengan Postman
- Method: POST
- URL: `http://localhost/project_ci_api/index.php/api/create_user`
- Headers:
  - Content-Type: application/x-www-form-urlencoded
- Body (x-www-form-urlencoded):
  - username: testuser
  - password: 123456
  - name: Test User
  - level: user
  - email: test@example.com

## 🔍 Debug Information

Aplikasi akan menampilkan informasi debug di console:
- Response status code
- Response body

Untuk melihat debug info:
```bash
flutter run -d chrome
```

Kemudian check console di browser (F12 -> Console)

## ⚡ Troubleshooting

### Error 400 (Bad Request)
- **Penyebab:** Format data salah atau field required kosong
- **Solusi:** Pastikan semua field terisi dan format sesuai

### Error 404 (Not Found)
- **Penyebab:** Endpoint tidak ditemukan
- **Solusi:** Pastikan server CodeIgniter berjalan dan endpoint benar

### Error 500 (Server Error)
- **Penyebab:** Error di server CodeIgniter
- **Solusi:** Check log server CodeIgniter

### CORS Error (Web)
- **Penyebab:** CORS policy di server
- **Solusi:** Tambahkan CORS header di server CodeIgniter

## 📝 Notes

1. **No Hash/Encryption:** Password tidak di-hash karena server tidak menggunakan database
2. **Plain Text:** Semua data dikirim dalam bentuk plain text
3. **Form Data:** Menggunakan `application/x-www-form-urlencoded` bukan JSON
4. **Level Values:** 
   - "user" untuk User (Level 1)
   - "admin" untuk Admin (Level 2)

## 🔐 Security Warning

⚠️ **PERINGATAN KEAMANAN:**

Aplikasi ini mengirim password dalam bentuk plain text tanpa enkripsi. Ini TIDAK AMAN untuk production environment!

**Hanya gunakan untuk:**
- Development/Testing
- Local environment
- Demo purpose

**Untuk production, WAJIB:**
- Gunakan HTTPS
- Hash password di server
- Implementasi proper authentication
- Gunakan database yang aman

