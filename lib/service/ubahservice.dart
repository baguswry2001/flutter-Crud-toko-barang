// ubahuserservice.dart

import 'package:dio/dio.dart';

class UbahUserService {
  final Dio _dio = Dio();
  final String baseUrl;

  UbahUserService({required this.baseUrl});

  // Ambil data String berdasarkan user ID
  Future<Map<String, dynamic>> getUserByid({required String idUser}) async {
    final response = await _dio.post(
      '$baseUrl/Admin/ubahuser/aksi_getuserbyid',
      data: {
        'iduser': idUser // gunakan iduser (bukan id_user)
      },
      options: Options(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        },
      ),
    );

    return response.data;
  }

  // Update data user
  Future<Map<String, dynamic>> updateUser({
    required String iduser,
    required String nama,
    required String username,
    required String password,
    required String email,
    required String alamat,
    required String level,
  }) async {
    final response = await _dio.post(
      '$baseUrl/Admin/ubahuser/aksi_updateuser',
      data: {
        'iduser': iduser, // sama seperti di backend PHP-mu
        'nama': nama,
        'username': username,
        'password': password,
        'email': email,
        'alamat': alamat,
        'level': level,
      },
      options: Options(
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        },
      ),
    );

    return response.data;
  }
}