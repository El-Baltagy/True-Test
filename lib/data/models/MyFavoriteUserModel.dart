class MyFavoriteUserModel {
  List<MyFavoriteUserResponseModel>? subscribers;

  MyFavoriteUserModel({this.subscribers});

  MyFavoriteUserModel.fromJson(Map<String, dynamic> json) {
    if (json['subscribers'] != null) {
      subscribers = <MyFavoriteUserResponseModel>[];
      json['subscribers'].forEach((v) {
        subscribers!.add(MyFavoriteUserResponseModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (subscribers != null) {
      data['subscribers'] = subscribers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MyFavoriteUserResponseModel {
  int? id;
  int? userId;
  int? subscriberId;
  String? createdAt;
  String? updatedAt;
  User? user;

  MyFavoriteUserResponseModel(
      {this.id,
        this.userId,
        this.subscriberId,
        this.createdAt,
        this.updatedAt,
        this.user});

  MyFavoriteUserResponseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    subscriberId = json['subscriber_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['subscriber_id'] = subscriberId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? userName;
  String? phoneNumber;
  String? photo;
  String? email;
  String? emailVerifiedAt;
  int? isVerified;
  String? location;
  int? type;
  int? renewCount;
  String? fcmToken;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  int? productsCount;
  String? userImagePath;

  User(
      {this.id,
        this.firstName,
        this.lastName,
        this.userName,
        this.phoneNumber,
        this.photo,
        this.email,
        this.emailVerifiedAt,
        this.isVerified,
        this.location,
        this.type,
        this.renewCount,
        this.fcmToken,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.productsCount,
        this.userImagePath});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    userName = json['user_name'];
    phoneNumber = json['phone_number'];
    photo = json['photo'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    isVerified = json['isVerified'];
    location = json['location'];
    type = json['type'];
    renewCount = json['renew_count'];
    fcmToken = json['fcm_token'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    productsCount = json['products_count'];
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
    data['email_verified_at'] = emailVerifiedAt;
    data['isVerified'] = isVerified;
    data['location'] = location;
    data['type'] = type;
    data['renew_count'] = renewCount;
    data['fcm_token'] = fcmToken;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['products_count'] = productsCount;
    data['user_image_path'] = userImagePath;
    return data;
  }
}
