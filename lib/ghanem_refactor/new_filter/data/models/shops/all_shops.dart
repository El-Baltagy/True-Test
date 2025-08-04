class AllShopsResponse {
  bool? success;
  Data? data;
  String? message;

  AllShopsResponse({this.success, this.data, this.message});

  AllShopsResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  List<Shops>? shops;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? path;
  int? perPage;
  int? to;
  int? total;
  int? currentPage;

  Data({this.currentPage, this.shops, this.firstPageUrl, this.from, this.lastPage, this.lastPageUrl, this.links, this.path, this.perPage, this.to, this.total});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      shops = <Shops>[];
      json['data'].forEach((v) {
        shops!.add(Shops.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
    path = json['path'];
    perPage = json['per_page'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    if (shops != null) {
      data['data'] = shops!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = firstPageUrl;
    data['from'] = from;
    data['last_page'] = lastPage;
    data['last_page_url'] = lastPageUrl;
    if (links != null) {
      data['links'] = links!.map((v) => v.toJson()).toList();
    }
    data['path'] = path;
    data['per_page'] = perPage;
    data['to'] = to;
    data['total'] = total;
    return data;
  }
}

class Shops {
  int? id;
  String? shopName;
  String? shopLocation;
  String? shopPhone;
  int? userId;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  User? user;

  Shops({this.id, this.shopName, this.shopLocation, this.shopPhone, this.userId, this.deletedAt, this.createdAt, this.updatedAt, this.user});

  Shops.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shopName = json['shop_name'];
    shopLocation = json['shop_location'];
    shopPhone = json['shop_phone'];
    userId = json['user_id'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['shop_name'] = shopName;
    data['shop_location'] = shopLocation;
    data['shop_phone'] = shopPhone;
    data['user_id'] = userId;
    data['deleted_at'] = deletedAt;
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
  String? userType;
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
      this.userType,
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
    userType = json['user_type'];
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
    data['user_type'] = userType;
    data['user_image_path'] = userImagePath;
    return data;
  }
}

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['label'] = label;
    data['active'] = active;
    return data;
  }
}

extension UserEx on User? {
  String? getFullName() => "${this?.firstName ?? ''} ${this?.lastName ?? ''}";
  String? getImageUrl() => '${this?.userImagePath ?? ''}/${this?.photo ?? ''}';
// String? getImageUrl() => "https://cdn.discordapp.com/attachments/976997370132848640/1120308189448110181/Vijay_VJ_Eid-al-Adha_lantern_gold_in_dark_backgroud_2bf6bbed-76d0-41dc-a5cb-95aa53072ad0.png";
// String? getImageUrl() => "https://media.discordapp.net/attachments/976997370132848640/1120307646570975252/jokeman_President_of_Cybernetic_Dynamo_shaking_hands_with_an_al_b64c9225-ae8d-40e2-b154-2c53f440e71b.png?width=406&height=406";
// String? getImageUrl() => "https://cdn.discordapp.com/attachments/997267642115182602/1120310756278280222/k.emirhan_angry_street_cat_t-shirt_design_black_background_mode_f3cff062-d92a-4a88-8958-35b91606f888.png";
// String? getImageUrl() => "https://media.discordapp.net/attachments/997267642115182602/1120311121958666350/cc25871d-aa9e-4db8-ba82-8e1b756bdc05.png?width=725&height=406";
}
