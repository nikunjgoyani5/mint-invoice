class OtpVerificationResponse {
  final String? message;
  final Data? data;

  OtpVerificationResponse({
    this.message,
    this.data,
  });

  factory OtpVerificationResponse.fromJson(Map<String, dynamic> json) =>
      OtpVerificationResponse(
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
  final String? email;

  Data({
    this.token,
    this.email,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        token: json['token'],
    email: json['email'],
      );

  Map<String, dynamic> toJson() => {
        'token': token,
        'email': email,
      };
}
