import 'package:dio/dio.dart';
import 'package:database/Model/User.dart';

class TampilUserService {
  final String baseUrl;
  final Dio _dio = Dio();

  TampilUserService({required this.baseUrl});

  Future<User> getUser() async {
    try {
      final response = await _dio.post(
        '$baseUrl/Admin/Tampiluser/aksi_tampiluser',
        options: Options(
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      // Pastikan status code dan data valid
      if (response.statusCode == 200) {
        // Dio biasanya sudah otomatis decode JSON,
        // tapi kita pastikan datanya bertipe Map atau String.
        if (response.data is Map<String, dynamic>) {
          // Jika response.data sudah berupa Map
          return User.fromJson(response.data);
        } else if (response.data is String) {
          // Jika server mengirim string JSON mentah
          return userFromJson(response.data);
        } else {
          throw Exception('Format respons tidak dikenali');
        }
      } else {
        throw Exception(
          'Gagal memuat data user (Kode: ${response.statusCode})',
        );
      }
    } on DioException catch (e) {
      // Tangani error jaringan dan server
      if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception('Koneksi timeout. Periksa jaringan Anda.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Server tidak merespons dalam waktu lama.');
      } else if (e.type == DioExceptionType.connectionError) {
        throw Exception('Tidak dapat terhubung ke server.');
      } else {
        throw Exception('Kesalahan jaringan: ${e.message}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan saat memuat data: $e');
    }
  }
}
