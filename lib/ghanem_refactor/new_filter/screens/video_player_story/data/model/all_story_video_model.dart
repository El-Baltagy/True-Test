import '../../../../../../app/shared/model/base_pagination_response.dart';
import '../../../../../../app/utils/images.dart';
import '../../../../../../data/models/product_model.dart';
import '../../../../../../modules/stories/data/models/one_story_model.dart';

class AllStoryVideoModel {
  List<AllStoryVideoResponseModel>? data;
  BasePaginationResponse? meta;

  AllStoryVideoModel({this.data, this.meta});

  AllStoryVideoModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <AllStoryVideoResponseModel>[];
      json['data'].forEach((v) {
        data!.add(AllStoryVideoResponseModel.fromJson(v));
      });
    }
    meta = json['meta'] != null ? BasePaginationResponse.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class AllStoryVideoResponseModel {
  int? id;
  int? productId;
  int? userId;
  String? videoPath;
  int? views;
  int? likes;
  bool? isLikeVideo;
  Product? product;
  User? user;

  AllStoryVideoResponseModel(
      {this.id,
        this.productId,
        this.userId,
        this.videoPath,
        this.isLikeVideo,
        this.likes,
        this.views,
        this.product,
        this.user});

  AllStoryVideoResponseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    userId = json['user_id'];
    isLikeVideo = json['is_like'];
    videoPath = json['video_path'];
    views = json['views'];
    likes = json['likes'];
    product =
    json['product'] != null ? Product.fromJson(json['product']) : null;
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_id'] = productId;
    data['user_id'] = userId;
    data['video_path'] = videoPath;
    data['is_like'] = isLikeVideo;
    data['views'] = views;
    data['likes'] = likes;
    if (product != null) {
      data['product'] = product!.toJson();
    }
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

extension StoryItemResponseEx on AllStoryVideoResponseModel? {
  OneStoryModel toOneStoryModel() {
    return OneStoryModel(
      id: this?.id ?? -1,
      viewsCount: this?.views ?? 0,
      productId: this?.product?.id ?? -1,
      productName: this?.product?.name ?? '',
      urlVideo: this?.videoPath,
      // urlVideo: 'https://fabrics.germaniatek.net/storage/app/public/images/EDx0UOeFH9syGIqbWCPXo7EylLzssPCVKDuLDXCo.mp4',
      username: "${this?.user?.firstName ?? ''} ${this?.user?.lastName ?? ''}",
      userAvatar: "${this?.user?.userImagePath ?? ''}/${this?.user?.photo ?? ''}",
    );
  }
}

class Product {
  int? id;
  int? userId;
  int? categoryId;
  int? areaId;
  int? subCategoryId;
  int? brandId;
  int? countryId;
  int? stateId;
  String? name;
  dynamic price;
  dynamic oldPrice;
  String? location;
  String? longitude;
  String? latitude;
  String? description;
  int? isSold;
  int? isTop;
  int? status;
  int? expire;
  List<ImagesP>? images;
  String? whatsNumber;
  int? isNotify;
  String? productPriceType;
  int? renewCount;
  int? originalPrice;
  int? oldOriginalPrice;
  String? deletedAt;
  String? createdAt;
  String? createdDate;
  String? updatedAt;
  int? subBrandId;
  String? currency;
  String? deleteReson;
  String? phoneNumber;
  int? allowWhats;
  int? allowCall;
  int? isActive;

  Product(
      {this.id,
        this.userId,
        this.categoryId,
        this.areaId,
        this.subCategoryId,
        this.brandId,
        this.countryId,
        this.stateId,
        this.name,
        this.price,
        this.createdDate,
        this.originalPrice,
        this.oldOriginalPrice,
        this.images,
        this.oldPrice,
        this.location,
        this.longitude,
        this.latitude,
        this.description,
        this.isSold,
        this.isTop,
        this.status,
        this.expire,
        this.whatsNumber,
        this.isNotify,
        this.productPriceType,
        this.renewCount,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.subBrandId,
        this.currency,
        this.deleteReson,
        this.phoneNumber,
        this.allowWhats,
        this.allowCall,
        this.isActive});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    categoryId = json['category_id'];
    areaId = json['area_id'];
    subCategoryId = json['sub_category_id'];
    brandId = json['brand_id'];
    countryId = json['country_id'];
    stateId = json['state_id'];
    name = json['name'];
    price = json['price'];
    oldPrice = json['old_price'];
    originalPrice = double.tryParse((json["original_price"] ?? 0).toString())?.toInt();
    oldOriginalPrice = json['original_old_price'];
    location = json['location'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    description = json['description'];
    isSold = json['is_sold'];
    isTop = json['is_top'];
    createdDate = json['created_date'];
    status = json['status'];
    expire = json['expire'];
    whatsNumber = json['whats_number'];
    isNotify = json['is_notify'];
    productPriceType = json['product_price_type'];
    renewCount = json['renew_count'];
    deletedAt = json['deleted_at'];
    if (json['mobileimages'] != null) {
      images = <ImagesP>[];
      json['mobileimages'].forEach((v) {
        images!.add(ImagesP.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    subBrandId = json['sub_brand_id'];
    currency = json['currency'];
    deleteReson = json['delete_reson'];
    phoneNumber = json['phone_number'];
    allowWhats = json['allow_whats'];
    allowCall = json['allow_call'];
    isActive = json['is_active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['category_id'] = categoryId;
    data['area_id'] = areaId;
    data['sub_category_id'] = subCategoryId;
    data['brand_id'] = brandId;
    data['country_id'] = countryId;
    data['state_id'] = stateId;
    data['name'] = name;
    data['price'] = price;
    data['old_price'] = oldPrice;
    data['location'] = location;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['description'] = description;
    data['is_sold'] = isSold;
    data['is_top'] = isTop;
    data['status'] = status;
    data['expire'] = expire;
    data['whats_number'] = whatsNumber;
    data['is_notify'] = isNotify;
    data['product_price_type'] = productPriceType;
    data['renew_count'] = renewCount;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['sub_brand_id'] = subBrandId;
    data['currency'] = currency;
    data['delete_reson'] = deleteReson;
    data['phone_number'] = phoneNumber;
    data['allow_whats'] = allowWhats;
    data['allow_call'] = allowCall;
    data['is_active'] = isActive;
    return data;
  }
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? photo;
  String? userImagePath;

  User(
      {this.id, this.firstName, this.lastName, this.photo, this.userImagePath});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    photo = json['photo'];
    userImagePath = json['user_image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['photo'] = photo;
    data['user_image_path'] = userImagePath;
    return data;
  }
}

extension ProductModelEx on Product? {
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

extension UserClipEx on User? {
  String? getImg(String? path) {
    if (path == null) return this?.photo;
    return "$path${this?.photo ?? ''}";
  }
}
