// hpsservice.dart

import 'package:dio/dio.dart';
import 'dart:convert';

class HapusUserService {
  final Dio _dio = Dio();
  final String baseUrl;

  HapusUserService({required this.baseUrl});

  Future<Map<String, dynamic>> hapusUser({required String iduser}) async {
    try {
      final response = await _dio.post(
        '$baseUrl/Admin/Hapususer/aksi_hapus_user',
        data: {
          'iduser': iduser
        },
        options: Options(
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
          },
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ), // Options
      );

      // Dio otomatis decode JSON, tapi untuk jaga-jaga kita cek tipe-nya
      if (response.statusCode == 200) {
        if (response.data is Map<String, dynamic>) {
          return response.data;
        } else if (response.data is String) {
          return json.decode(response.data);
        } else {
          return {
            'status': false,
            'message': 'Format data tidak valid'
          };
        }
      } else {
        return {
          'status': false,
          'message': 'Server error'
        };
      }
    } catch (e) {
      // Tangani semua error dalam 1 blok catch
      return {
        'status': false,
        'message': 'Error: ${e.toString()}'
      };
    }
  }
}