// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

import '../../../exports.dart';

UsersModel userModelFromJson(String str) =>
    UsersModel.fromJson(json.decode(str));

String userModelToJson(UsersModel data) => json.encode(data.toJson());

class UsersModel {
  bool? status;
  String? message;
  UserData? data;

  UsersModel({
    this.status,
    this.message,
    this.data,
  });

  factory UsersModel.fromJson(Map<String, dynamic> json) => UsersModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : UserData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
      };
}

class UserData {
  String? token;
  Users? user;

  UserData({
    this.token,
    this.user,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        token: json['token'],
        user: json['user'] == null ? null : Users.fromJson(json['user']),
      );

  Map<String, dynamic> toJson() => {
        'token': token,
        'user': user?.toJson(),
      };
}

class Users {
  String? id;
  String? role;
  String? email;
  dynamic mobileNumber;
  List<BusinessInfo>? businesses;
  bool? isSubscribe;
  int? withoutIAPUsingFeatureCounts;
  int? currentUserSessionCount;

  Users({
    this.id,
    this.role,
    this.email,
    this.mobileNumber,
    this.businesses,
    this.isSubscribe,
    this.withoutIAPUsingFeatureCounts,
    this.currentUserSessionCount,
  });

  factory Users.fromJson(Map<String, dynamic> json) => Users(
        id: json['_id'],
        role: json['role'],
        email: json['email'],
        mobileNumber: json['mobileNumber'],
        businesses: json['businesses'] == null
            ? []
            : List<BusinessInfo>.from(
                json['businesses']!.map((x) => BusinessInfo.fromJson(x))),
        isSubscribe: json['isSubscribe'],
        withoutIAPUsingFeatureCounts: json['withoutIAPUsingFeatureCounts'],
        currentUserSessionCount: json['currentUserSessionCount'],
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'role': role,
        'email': email,
        'mobileNumber': mobileNumber,
        'businesses': businesses == null
            ? []
            : List<dynamic>.from(businesses!.map((x) => x.toJson())),
        'isSubscribe': isSubscribe,
        'withoutIAPUsingFeatureCounts': withoutIAPUsingFeatureCounts,
        'currentUserSessionCount': currentUserSessionCount,
      };
}
