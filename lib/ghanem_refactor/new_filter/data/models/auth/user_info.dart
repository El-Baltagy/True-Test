class UserInfoResponse {
  bool? success;
  UserInfo? data;
  String? message;

  UserInfoResponse({this.success, this.data, this.message});

  UserInfoResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? UserInfo.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }

}

class UserInfo {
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
  String? createdAt;
  String? updatedAt;
  String? userType;
  String? userImagePath;
  Shop? shop;
  LastPackage? lastPackage;

  UserInfo(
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
      this.createdAt,
      this.updatedAt,
      this.userType,
      this.userImagePath,
      this.lastPackage,
      this.shop});

  UserInfo.fromJson(Map<String, dynamic> json) {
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
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userType = json['user_type'];
    userImagePath = json['user_image_path'];
    shop = json['shop'] != null ? Shop.fromJson(json['shop']) : null;
    lastPackage = json['last_package'] != null ? LastPackage.fromJson(json['last_package']) : null;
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
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['user_type'] = userType;
    data['user_image_path'] = userImagePath;
    if (shop != null) {
      data['shop'] = shop!.toJson();
    }
    if (lastPackage != null) {
      data['lastPackage'] = lastPackage!.toJson();
    }
    return data;
  }


}

class LastPackage {
  int? id;
  int? userId;
  int? coinPackageId;
  String? paymentStatus;
  String? paymentId;
  num? paidAmount;
  String? createdAt;
  String? updatedAt;
  Package? package;

  LastPackage(
      {this.id,
        this.userId,
        this.coinPackageId,
        this.paymentStatus,
        this.paymentId,
        this.paidAmount,
        this.createdAt,
        this.updatedAt,
        this.package});

  LastPackage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    coinPackageId = json['coin_package_id'];
    paymentStatus = json['payment_status'];
    paymentId = json['payment_id'];
    paidAmount = json['paid_amount'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    package =
    json['package'] != null ? new Package.fromJson(json['package']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['coin_package_id'] = this.coinPackageId;
    data['payment_status'] = this.paymentStatus;
    data['payment_id'] = this.paymentId;
    data['paid_amount'] = this.paidAmount;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.package != null) {
      data['package'] = this.package!.toJson();
    }
    return data;
  }
}

class Package {
  int? id;
  String? price;
  int? months;
  String? name;
  String? details;
  String? googlePayId;
  String? applePayId;
  String? image;

  Package(
      {this.id,
        this.price,
        this.months,
        this.name,
        this.details,
        this.googlePayId,
        this.applePayId,
        this.image});

  Package.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    price = json['price'];
    months = json['months'];
    name = json['name'];
    details = json['details'];
    googlePayId = json['google_pay_id'];
    applePayId = json['apple_pay_id'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['price'] = this.price;
    data['months'] = this.months;
    data['name'] = this.name;
    data['details'] = this.details;
    data['google_pay_id'] = this.googlePayId;
    data['apple_pay_id'] = this.applePayId;
    data['image'] = this.image;
    return data;
  }
}

class Shop {
  int? id;
  String? shopName;
  String? shopLocation;
  String? shopPhone;
  int? userId;
  String? createdAt;
  String? updatedAt;

  Shop({this.id, this.shopName, this.shopLocation, this.shopPhone, this.userId, this.createdAt, this.updatedAt});

  Shop.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shopName = json['shop_name'];
    shopLocation = json['shop_location'];
    shopPhone = json['shop_phone'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['shop_name'] = shopName;
    data['shop_location'] = shopLocation;
    data['shop_phone'] = shopPhone;
    data['user_id'] = userId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

extension UserEx on UserInfo? {
  String? getImageUrl() => '${this?.userImagePath ?? ''}/${this?.photo ?? ''}';

  void updateFrom(UserInfoResponse? info) {
    print('onTapCategory   sss ${this?.lastPackage == null}');
    if (info == null) return;
    this?.lastPackage = info.data?.lastPackage;
    print('onTapCategory onTapCategory   package sss ${this?.lastPackage == null}');
    print('onTapCategory onTapCategory   package sss ${this?.lastPackage?.package?.name}');
    print('onTapCategory onTapCategory   package sss ${info.data?.lastPackage?.package?.name}');
    // this?.lastPackage?.paymentId = info.data?.lastPackage?.paymentId;
    // this?.lastPackage?.package?.id = info.data?.lastPackage?.package?.id;
    // this?.lastPackage?.package?.name = info.data?.lastPackage?.package?.name;
    // this?.lastPackage?.package?.name = info.data?.lastPackage?.package?.name;
  }
// String? getImageUrl() => "https://cdn.discordapp.com/attachments/976997370132848640/1120308189448110181/Vijay_VJ_Eid-al-Adha_lantern_gold_in_dark_backgroud_2bf6bbed-76d0-41dc-a5cb-95aa53072ad0.png";
}
