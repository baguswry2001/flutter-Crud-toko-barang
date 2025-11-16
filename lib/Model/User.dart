import 'dart:convert';

class User {
  final bool status;
  final String message;
  final List<Datum> data;

  User({
    required this.status,
    required this.message,
    required this.data,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      status: json['status'] == true || json['status'] == 'berhasil_cuy',
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((x) => Datum.fromJson(x))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class Datum {
  final String iduser;
  final String username;
  final String password;
  final String name;
  final String email;
  final String alamat;
  final String level;

  Datum({
    required this.iduser,
    required this.username,
    required this.password,
    required this.name,
    required this.email,
    required this.alamat,
    required this.level,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      iduser: json['iduser']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      alamat: json['alamat']?.toString() ?? '',
      level: json['level']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'iduser': iduser,
      'username': username,
      'password': password,
      'name': name,
      'email': email,
      'alamat': alamat,
      'level': level,
    };
  }
}

