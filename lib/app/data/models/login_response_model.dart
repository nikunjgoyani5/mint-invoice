class LoginResponseModel {
  final String? message;
  final Data? data;

  LoginResponseModel({
    this.message,
    this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        message: json['message'],
        data: json['data'] == null ? null : Data.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'message': message,
        'data': data?.toJson(),
      };
}

class Data {
  final String? token;
  final User? user;

  Data({
    this.token,
    this.user,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        token: json['token'],
        user: json['user'] == null ? null : User.fromJson(json['user']),
      );

  Map<String, dynamic> toJson() => {
        'token': token,
        'user': user?.toJson(),
      };
}

class User {
  String? id;
  String? role;
  String? email;
  String? mobileNumber;

  User({
    this.id,
    this.role,
    this.email,
    this.mobileNumber,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['_id'],
        role: json['role'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'role': role,
        'email': email,
        'mobileNumber': mobileNumber,
      };
}
