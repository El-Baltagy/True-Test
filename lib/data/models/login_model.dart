import 'dart:convert' as c;

import 'package:shop/ghanem_refactor/new_filter/data/models/auth/user_info.dart';
import 'package:shop/main.dart';

class LoginModel {
  bool? success;
  Data? user;
  String? message;

  LoginModel({this.success, this.user, this.message});

  LoginModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    user = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (user != null) {
      data['data'] = user!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  int? id;
  String? firstName;
  String? lastName;
  String? userName;
  String? phoneNumber;
  String? photo;
  String? email;
  int? isVerified;
  int? type;
  int? renewCount;
  String? fcmToken;
  String? createdAt;
  String? updatedAt;
  int? subscribersCount;
  String? token;
  String? userImagePath;

  Data(
      {this.id,
      this.firstName,
      this.lastName,
      this.userName,
      this.phoneNumber,
      this.photo,
      this.email,
      this.isVerified,
      this.type,
      this.renewCount,
      this.fcmToken,
      this.createdAt,
      this.updatedAt,
      this.subscribersCount,
      this.token,
      this.userImagePath});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    userName = json['user_name'];
    phoneNumber = json['phone_number'];
    photo = json['photo'];
    email = json['email'];
    isVerified = json['isVerified'];
    type = json['type'];
    renewCount = json['renew_count'];
    fcmToken = json['fcm_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    subscribersCount = json['subscribers_count'];
    token = json['token'];
    userImagePath = json['user_image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['user_name'] = userName;
    data['phone_number'] = phoneNumber;
    data['photo'] = photo;
    data['email'] = email;
    data['isVerified'] = isVerified;
    data['type'] = type;
    data['renew_count'] = renewCount;
    data['fcm_token'] = fcmToken;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['subscribers_count'] = subscribersCount;
    data['token'] = token;
    data['user_image_path'] = userImagePath;
    return data;
  }
}

extension LoginResponseEx on LoginModel? {
  bool get isNotHaveToken => (token == null || token!.isEmpty);

  bool get isHaveToken => !isNotHaveToken;

  String? get token => this?.user?.token;

  String get fullName => '${this?.user?.firstName ?? ''} ${this?.user?.lastName ?? ''}';

  String? get fullImgPath => this?.user?.photo;

  bool isMe(int? id) {
    if (id == null || this?.user?.id == null) return false;
    return this?.user?.id == id;
  }

  LoginModel fromString(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) return LoginModel();
    return LoginModel.fromJson(c.json.decode(jsonString ));
  }

  void updateFrom(UserInfoResponse? info) {
    if (info == null) return;
    this?.user?.firstName = info.data?.firstName;
    this?.user?.lastName = info.data?.lastName;
    this?.user?.phoneNumber = info.data?.phoneNumber;
    this?.user?.email = info.data?.email;
    this?.user?.photo = info.data?.getImageUrl();
    loginResponse = loginResponse;
  }
}
