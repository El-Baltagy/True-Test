

class ProductModel {
  int? id;
  String? name;
  int? originalPrice;
  int? price;
  int? oldPrice;
  String? location;
  String? createdDate;
  String? description;
  double? rate;
  List<ImagesP>? images;
  Category? category;
  String? imagesPath;
  User? user;
  bool? isSubscriber;
  String? productPriceType;
  int? userId,is_top,package_id,is_active,expire;

  ProductModel({
    this.id,
    this.name,
    this.expire,
    this.is_top,
    this.package_id,
    this.is_active,
    this.originalPrice,
    this.price,
    this.createdDate,
    this.oldPrice,
    this.location,
    this.images,
    this.category,
    this.description,
    this.rate,
    this.imagesPath,
  });

  ProductModel.fromJson(Map json) {
    id = json["id"] ?? 0;
    expire = json["expire"] ?? 0;
    is_active = json["is_active"] ?? 0;
    package_id = json["package_id"] ?? 0;
    is_top = json["is_top"] ?? 0;
    name = json["name"] ?? "";
    // storyUrl = "https://fabrics.germaniatek.net/storage/app/public/images/EDx0UOeFH9syGIqbWCPXo7EylLzssPCVKDuLDXCo.mp4";
    // storyViews = Random().nextInt(9999);
    createdDate = json["created_date"] ?? "";
    originalPrice = double.tryParse((json["original_price"] ?? 0).toString())?.toInt(); //120
    price = double.tryParse((json["price"] ?? 0).toString())?.toInt(); //120
    oldPrice = double.tryParse((json["old_price"] ?? 0).toString())?.toInt(); //150
    location = json["location"] ?? "";
    description = json["description"] ?? "";
    isSubscriber = json['is_subscriber'];
    userId = json['user_id'];
    productPriceType = json['product_price_type'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;

    if (json['images'] != null) {
      images = <ImagesP>[];
      json['images'].forEach((v) {
        images!.add(ImagesP.fromJson(v));
      });
    }
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    rate = double.parse((json["rate"] ?? 0.0).toString());
    imagesPath = json["images_path"] ?? "http://shop-crm.germaniatek.net/public/storage/uploads/products/";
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
  dynamic emailVerifiedAt;
  int? isVerified;
  dynamic location;
  int? type;
  int? renewCount;
  String? fcmToken;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? productsCount;
  String? userImagePath;

  User({
    this.id,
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
    this.userImagePath,
  });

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
}

class OwnerContacts {
  int? id;
  String? userName;
  String? userFirstName;
  String? userLastName;
  String? email;
  String? phoneNumber;
  String? userImagePath;
  dynamic photo;
  String? location;
  double? rate;

  OwnerContacts({
    required this.id,
    required this.userName,
    required this.email,
    this.userFirstName,
    this.userLastName,
    required this.location,
    required this.userImagePath,
    required this.phoneNumber,
    required this.photo,
    required this.rate,
  });

  OwnerContacts.fromJson(Map json) {
    id = json["id"] ?? 0;
    userName = json["user_name"] ?? "User";
    email = json["email"] ?? "";
    userFirstName = json['first_name'];
    userLastName = json['last_name'];
    userImagePath = json['user_image_path'];
    phoneNumber = json["phone_number"] ?? "";
    photo = json["photo"];
    location = json["location"] ?? "";
    rate = json["rate"] ?? 0;
  }
}

class Category {
  int? id;
  String? name;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Category({this.id, this.name, this.deletedAt, this.createdAt, this.updatedAt});

  Category.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class ImagesP {
  int? id;
  String? name;

  ImagesP({this.id, this.name});

  ImagesP.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  @override
  String toString() {
    return 'ImagesP{id: $id, name: $name}';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}

extension ProductModelEx on ProductModel? {
  // OneStoryModel toOneStoryModel() {
  //   return OneStoryModel(
  //     // viewsCount: this?.storyViews ?? 0,
  //     productId: this?.id ?? -1,
  //     productName: this?.name ?? '',
  //     // urlVideo: this?.storyUrl,
  //   );
  // }

    List<String> get photoList => this?.images?.map((e) => "${e.name}").toList() ?? [];
  // List<String> get photoList => this?.images?.map((e) => "${this?.imagesPath}${e.name}").toList() ?? [];

  // List<String> get photoList => this?.images?.map((e) => e.name ?? '').toList() ?? [];

  double get proTax {
    if (this?.oldPrice == null || this?.price == null) return 0;
    double p = ((this!.oldPrice! - this!.price!) / this!.oldPrice! * 100);
    return p.isFinite ? p.toDouble() : 0;
  }
}
