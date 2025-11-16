import 'dart:convert';

import 'package:database/Model/barang.dart';
import 'package:http/http.dart' as http;

class ApiFormatException implements Exception {
  ApiFormatException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ApiService {
  static const String _baseUrl = 'http://localhost/project_ci_api/index.php';
  static const String _apiBase = '$_baseUrl/api';
  static const String _barangBase = '$_baseUrl/admin/barang';
  
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static bool _isSuccess(dynamic rawStatus) {
    if (rawStatus is bool) return rawStatus;
    if (rawStatus is num) return rawStatus == 1;
    if (rawStatus is String) {
      final normalized = rawStatus.toLowerCase();
      return normalized == 'success' ||
          normalized == 'berhasil' ||
          normalized == 'berhasil_cuy' ||
          normalized == 'true';
    }
    return false;
  }

  static Map<String, dynamic> _decodeResponse(http.Response response) {
    final body = response.body;
    if (body.isEmpty) {
      throw ApiFormatException('Server tidak mengembalikan data (status: ${response.statusCode})');
    }

    final trimmed = body.trimLeft();
    if (trimmed.startsWith('<')) {
      throw ApiFormatException(
        'Server mengembalikan HTML. Status: ${response.statusCode}. '
        'Pastikan endpoint benar dan mengembalikan JSON.',
      );
    }

    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      throw ApiFormatException('Format respons tidak valid: $body');
    } on FormatException catch (e) {
      throw ApiFormatException('Gagal membaca respons server: ${e.message}');
    }
  }

  static Future<Map<String, dynamic>> login(String identifier, String password) async {
    try {
      return await _loginViaEndpoint(identifier, password);
    } on ApiFormatException catch (e) {
      // Fallback ke mekanisme lama (ambil list user) jika endpoint login error / tidak JSON
      try {
        final fallback = await _loginViaUserList(identifier, password);
        if (fallback['success'] == true) {
          return fallback;
        }
          return {
            'success': false,
          'message': fallback['message'] ?? e.message,
          };
      } catch (_) {
        return {
          'success': false,
          'message': 'Gagal login: ${e.message}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Gagal login: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> _loginViaEndpoint(String username, String password) async {
    final response = await http.post(
      Uri.parse('$_apiBase/login'),
      headers: const {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
      },
      body: {
        'username': username,
        'password': password,
      },
    );

    final result = _decodeResponse(response);
    final success = _isSuccess(result['status']);
    return {
      'success': success,
      'message': result['message'] ?? (success ? 'Login berhasil' : 'Login gagal'),
      'data': success ? result['data'] : null,
    };
  }

  static Future<Map<String, dynamic>> _loginViaUserList(
    String identifier,
    String password,
  ) async {
    final response = await http.get(
      Uri.parse('$_apiBase/users'),
      headers: headers,
    );

    final result = _decodeResponse(response);
    if (!_isSuccess(result['status'])) {
      return {
        'success': false,
        'message': result['message'] ?? 'Gagal memuat data user untuk login',
      };
    }

    final List<dynamic> users = (result['data'] as List<dynamic>? ?? []).toList();
    final lowerIdentifier = identifier.toLowerCase();

    Map<String, dynamic>? matchedUser;
    for (final dynamic item in users) {
      if (item is Map<String, dynamic>) {
        final username = item['username']?.toString().toLowerCase() ?? '';
        final email = item['email']?.toString().toLowerCase() ?? '';
        final storedPassword = item['password']?.toString() ?? '';

        final identifierMatches = username == lowerIdentifier || email == lowerIdentifier;
        if (identifierMatches && storedPassword == password) {
          matchedUser = item;
          break;
        }
      }
    }

    if (matchedUser == null) {
      return {
        'success': false,
        'message': 'Username/email atau password salah',
      };
    }

    return {
      'success': true,
      'message': 'Login berhasil',
      'data': {
        'iduser': matchedUser['iduser'],
        'username': matchedUser['username'],
        'name': matchedUser['name'],
        'email': matchedUser['email'],
        'level': matchedUser['level'],
      },
    };
  }

  static Future<Map<String, dynamic>> register(
    String username,
    String password,
    String name,
    String email,
    String level,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_apiBase/create_user'),
        headers: const {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
        body: {
          'username': username,
          'password': password,
          'name': name,
          'level': level,
          'email': email,
        },
      );

      final result = _decodeResponse(response);
      final success = _isSuccess(result['status']);
          return {
        'success': success,
        'message': result['message'] ?? (success ? 'Registrasi berhasil' : 'Registrasi gagal'),
        'data': result['data'],
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Gagal registrasi: $e',
      };
    }
  }

  static Future<List<Barang>> fetchBarangList({
    int? idBarang,
    String? kodeBarang,
  }) async {
    try {
      final queryParameters = <String, String>{};
      if (idBarang != null) {
        queryParameters['id_barang'] = idBarang.toString();
      }
      if (kodeBarang != null && kodeBarang.isNotEmpty) {
        queryParameters['kode_barang'] = kodeBarang;
      }

      final uri = Uri.parse(_barangBase).replace(
        queryParameters: queryParameters.isEmpty ? null : queryParameters,
      );

      final response = await http.get(uri, headers: headers);
      final result = _decodeResponse(response);

      if (!_isSuccess(result['status'])) {
        throw Exception(result['message'] ?? 'Gagal memuat data barang');
      }

      final data = result['data'];
      if (data is List) {
        return data.map((item) {
          if (item is Map<String, dynamic>) {
            return Barang.fromJson(item);
          }
          if (item is Map) {
            return Barang.fromJson(Map<String, dynamic>.from(item));
          }
          throw Exception('Format item barang tidak valid');
        }).toList();
      } else if (data is Map<String, dynamic>) {
        return [Barang.fromJson(data)];
      } else if (data is Map) {
        return [Barang.fromJson(Map<String, dynamic>.from(data))];
      }

      return [];
    } catch (e) {
      throw Exception('Gagal memuat data barang: $e');
    }
  }

  static Future<Barang> fetchBarangDetail(int idBarang) async {
    final items = await fetchBarangList(idBarang: idBarang);
    if (items.isEmpty) {
      throw Exception('Barang dengan ID $idBarang tidak ditemukan');
    }
    return items.first;
  }

  static Future<Map<String, dynamic>> createBarang({
    required String kodeBarang,
    required String namaBarang,
    required double hargaBeli,
    required double hargaJual,
    int? stok,
    String? kategori,
    String? satuan,
    String? deskripsi,
  }) async {
    try {
      // Sesuai dokumentasi: POST /admin/barang/store
      final response = await http.post(
        Uri.parse('$_barangBase/store'),
        headers: const {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
        body: {
          'kode_barang': kodeBarang,
          'nama_barang': namaBarang,
          'harga_beli': hargaBeli.toString(),
          'harga_jual': hargaJual.toString(),
          if (stok != null) 'stok': stok.toString(),
          if (kategori != null && kategori.isNotEmpty) 'kategori': kategori,
          if (satuan != null && satuan.isNotEmpty) 'satuan': satuan,
          if (deskripsi != null && deskripsi.isNotEmpty) 'deskripsi': deskripsi,
        },
      );

      final result = _decodeResponse(response);
      final success = _isSuccess(result['status']);
      
      // Cek jika ada error dari validasi
      if (result['errors'] != null) {
        final errors = result['errors'];
        String errorMessage = 'Validasi gagal: ';
        if (errors is Map) {
          errorMessage += errors.values.join(', ');
        } else {
          errorMessage += errors.toString();
        }
        return {
          'success': false,
          'message': errorMessage,
          'errors': errors,
        };
      }
      
      return {
        'success': success,
        'message': result['message'] ?? (success ? 'Barang berhasil ditambahkan' : 'Gagal menambahkan barang'),
        'data': result['data'],
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Gagal menambahkan barang: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> deleteBarang(int idBarang) async {
    try {
      // Sesuai dokumentasi: POST /admin/barang/delete dengan body id_barang
      final response = await http.post(
        Uri.parse('$_barangBase/delete'),
        headers: const {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
        body: {
          'id_barang': idBarang.toString(),
        },
      );

      final result = _decodeResponse(response);
      final success = _isSuccess(result['status']);
      return {
        'success': success,
        'message': result['message'] ?? (success ? 'Barang berhasil dihapus' : 'Gagal menghapus barang'),
        'data': result['data'],
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Gagal menghapus barang: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> updateBarang({
    int? idBarang,
    String? kodeBarang,
    String? namaBarang,
    double? hargaBeli,
    double? hargaJual,
    int? stok,
    String? kategori,
    String? satuan,
    String? deskripsi,
  }) async {
    try {
      // Sesuai dokumentasi: POST /admin/barang/update atau /update/{id}
      final Map<String, String> body = {};
      if (idBarang != null) body['id_barang'] = idBarang.toString();
      if (kodeBarang != null && kodeBarang.isNotEmpty) body['kode_barang'] = kodeBarang;
      if (namaBarang != null && namaBarang.isNotEmpty) body['nama_barang'] = namaBarang;
      if (hargaBeli != null) body['harga_beli'] = hargaBeli.toString();
      if (hargaJual != null) body['harga_jual'] = hargaJual.toString();
      if (stok != null) body['stok'] = stok.toString();
      if (kategori != null && kategori.isNotEmpty) body['kategori'] = kategori;
      if (satuan != null && satuan.isNotEmpty) body['satuan'] = satuan;
      if (deskripsi != null && deskripsi.isNotEmpty) body['deskripsi'] = deskripsi;

      if (body.isEmpty || !body.containsKey('id_barang')) {
        return {
          'success': false,
          'message': 'ID dan data perubahan wajib diisi',
        };
      }

      final response = await http.post(
        Uri.parse('$_barangBase/update'),
        headers: const {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
        body: body,
      );

      final result = _decodeResponse(response);
      final success = _isSuccess(result['status']);

      if (result['errors'] != null) {
        final errors = result['errors'];
        String errorMessage = 'Validasi gagal: ';
        if (errors is Map) {
          errorMessage += errors.values.join(', ');
        } else {
          errorMessage += errors.toString();
        }
        return {
          'success': false,
          'message': errorMessage,
          'errors': errors,
        };
      }

      return {
        'success': success,
        'message': result['message'] ?? (success ? 'Barang berhasil diperbarui' : 'Gagal memperbarui barang'),
        'data': result['data'],
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Gagal memperbarui barang: $e',
      };
    }
  }
}

class AuthService {
  // Simpan data user
  static Map<String, dynamic>? _userData;
  
  // Set user data
  static void setUserData(Map<String, dynamic> userData) {
    _userData = userData;
  }
  
  // Get user data
  static Map<String, dynamic>? getUserData() {
    return _userData;
  }
  
  // Clear user data
  static void clearUserData() {
    _userData = null;
  }
  
  // Check if user is logged in
  static bool isLoggedIn() {
    return _userData != null;
  }
  
  // Get user name
  static String? getUserName() {
    return _userData?['name'];
  }
  
  // Get user email
  static String? getUserEmail() {
    return _userData?['email'];
  }
  
  // Get user level
  static String? getUserLevel() {
    return _userData?['level'];
  }
}
