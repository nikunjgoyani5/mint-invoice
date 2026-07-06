// To parse this JSON data, do
//
//     final teamMemberModel = teamMemberModelFromJson(jsonString);

import 'dart:convert';

TeamMemberModel teamMemberModelFromJson(String str) =>
    TeamMemberModel.fromJson(json.decode(str));

String teamMemberModelToJson(TeamMemberModel data) =>
    json.encode(data.toJson());

class TeamMemberModel {
  bool? status;
  String? message;
  List<TeamMemberData>? data;

  TeamMemberModel({
    this.status,
    this.message,
    this.data,
  });

  factory TeamMemberModel.fromJson(Map<String, dynamic> json) =>
      TeamMemberModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<TeamMemberData>.from(
                json['data']!.map((x) => TeamMemberData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class TeamMemberData {
  String? id;
  dynamic address;
  List<String>? businesses;
  String? name;
  String? email;
  dynamic password;
  String? mobileNumber;
  dynamic providerId;
  String? provider;
  dynamic otp;
  dynamic otpExpiresAt;
  bool? isVerified;
  bool? isTeamMember;
  String? role;
  DateTime? createdAt;
  DateTime? updatedAt;

  TeamMemberData({
    this.id,
    this.address,
    this.businesses,
    this.name,
    this.email,
    this.password,
    this.mobileNumber,
    this.providerId,
    this.provider,
    this.otp,
    this.otpExpiresAt,
    this.isVerified,
    this.isTeamMember,
    this.role,
    this.createdAt,
    this.updatedAt,
  });

  factory TeamMemberData.fromJson(Map<String, dynamic> json) => TeamMemberData(
        id: json['_id'],
        address: json['address'],
        businesses: json['businesses'] == null
            ? []
            : List<String>.from(json['businesses']!.map((x) => x)),
        name: json['name'],
        email: json['email'],
        password: json['password'],
        mobileNumber: json['mobileNumber'],
        providerId: json['providerId'],
        provider: json['provider'],
        otp: json['otp'],
        otpExpiresAt: json['otpExpiresAt'],
        isVerified: json['isVerified'],
        isTeamMember: json['isTeamMember'],
        role: json['role'],
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'address': address,
        'businesses': businesses == null
            ? []
            : List<dynamic>.from(businesses!.map((x) => x)),
        'name': name,
        'email': email,
        'password': password,
        'mobileNumber': mobileNumber,
        'providerId': providerId,
        'provider': provider,
        'otp': otp,
        'otpExpiresAt': otpExpiresAt,
        'isVerified': isVerified,
        'isTeamMember': isTeamMember,
        'role': role,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };
}
