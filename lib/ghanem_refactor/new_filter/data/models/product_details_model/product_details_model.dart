import 'package:easy_localization/easy_localization.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/translations/locale_keys.g.dart';

class NewProductDetailsModel {
  int? id;
  int? userId;
  int? categoryId;
  int? subCategoryId;
  int? brandId, is_active;
  int? countryId;
  int? stateId;
  String? name;
  String? currency;
  String? productPriceType;
  double? price;
  int? originalPrice;
  int? originalOldPrice;
  double? oldPrice;
  String? location, phone_number;
  String? longitude;
  String? latitude;
  String? description,initDesc;
  int? isSold;
  int? isTop, package_id;
  int? status;
  int? expire;
  String? whatsNumber;
  List<Stories>? stories;
  int? isNotify;
  String? deletedAt,video;

  // String? createdAt;
  String? createdDate;
  String? updatedAt;
  List<OptionsDetails>? options;
  String? imagesPath;
  int? rate;
  int? allowWhats;
  int? allowCall;
  bool? isSubscriber;
  User? user;
  Category? category;
  Category? subcategory;
  Category? brand;
  Category? subBrand;
  List<Rates>? rates;
  Category? country;
  Category? state;
  List<Mobileimages>? mobileimages;
  int? subscribersCount;

  NewProductDetailsModel(
      {this.id,
      this.userId,
      this.categoryId,
      this.subCategoryId,
      this.video,
      this.brandId,
      this.countryId,
      this.stateId,
      this.initDesc,
      this.name,
      this.currency,
      this.allowCall,
      this.allowWhats,
      this.originalPrice,
      this.originalOldPrice,
      this.productPriceType,
      this.price,
      this.oldPrice,
      this.location,
      this.longitude,
      this.latitude,
      this.package_id,
      this.is_active,
      this.description,
      this.isSold,
      this.isTop,
      this.status,
      this.phone_number,
      this.expire,
      this.whatsNumber,
      this.isNotify,
      this.stories,
      this.deletedAt,
      // this.createdAt,
      this.createdDate,
      this.updatedAt,
      this.options,
      this.imagesPath,
      this.rate,
      this.isSubscriber,
      this.user,
      this.category,
      this.subcategory,
      this.brand,
      this.subBrand,
      this.rates,
      this.country,
      this.state,
      this.mobileimages});

  NewProductDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    categoryId = json['category_id'];
    subCategoryId = json['sub_category_id'];
    brandId = json['brand_id'];
    countryId = json['country_id'];
    stateId = json['state_id'];
    allowCall = json['allow_call'];
    allowWhats = json['allow_whats'];
    video = json['video'];
    name = json['name'];
    initDesc = json['desc_initial'];
    currency = json['currency'];
    if (json['stories'] != null) {
      stories = <Stories>[];
      json['stories'].forEach((v) {
        stories!.add(new Stories.fromJson(v));
      });
    }
    productPriceType = json['product_price_type'];
    originalPrice = int.tryParse(json['original_price'].toString().split(".").first);
    originalOldPrice = int.tryParse(json['original_old_price'].toString().split(".").first);
    price = double.tryParse(double.tryParse(json['price'].toString())?.toStringAsFixed(2) ?? "0");
    oldPrice = double.tryParse(double.tryParse(json['old_price'].toString())?.toStringAsFixed(2) ?? "0");
    location = json['location'];
    phone_number = json['phone_number'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    package_id = json['package_id'];
    description = json['description'];
    is_active = json['is_active'];
    isSold = json['is_sold'];
    isTop = json['is_top'];
    status = json['status'];
    expire = json['expire'];
    whatsNumber = json['whats_number'];
    isNotify = json['is_notify'];
    deletedAt = json['deleted_at'];
    // createdAt = json['created_at'];
    createdDate = json['created_date'];
    updatedAt = json['updated_at'];
    if (json['options'] != null) {
      options = <OptionsDetails>[];
      json['options'].forEach((v) {
        options!.add(OptionsDetails.fromJson(v));
      });
    }
    imagesPath = json['images_path'];
    subscribersCount = json['subscribers_count'];
    rate = json['rate'];
    isSubscriber = json['is_subscriber'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    subcategory = json['subcategory'] != null ? Category.fromJson(json['subcategory']) : null;
    brand = json['brand'] != null ? Category.fromJson(json['brand']) : null;
    subBrand = json['sub_brand'] != null ? Category.fromJson(json['sub_brand']) : null;
    if (json['rates'] != null) {
      rates = <Rates>[];
      json['rates'].forEach((v) {
        rates!.add(Rates.fromJson(v));
      });
    }
    country = json['country'] != null ? Category.fromJson(json['country']) : null;
    state = json['state'] != null ? Category.fromJson(json['state']) : null;
    if (json['mobileimages'] != null) {
      mobileimages = <Mobileimages>[];
      json['mobileimages'].forEach((v) {
        mobileimages!.add(Mobileimages.fromJson(v));
      });
    }
  }
}

class Stories {
  int? id;
  int? productId;
  int? userId;
  String? videoPath;
  int? views;
  int? likes;
  int? viewers;
  bool? userLikes;
  String? createdAt;
  String? updatedAt;

  Stories(
      {this.id, this.productId, this.userId, this.videoPath, this.views, this.likes, this.userLikes, this.viewers, this.createdAt, this.updatedAt});

  Stories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    userId = json['user_id'];
    videoPath = json['video_path'];
    userLikes = json['user_likes'];
    views = json['views'];
    likes = json['likes'];
    viewers = json['viewers'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_id'] = this.productId;
    data['user_id'] = this.userId;
    data['video_path'] = this.videoPath;
    data['user_likes'] = this.userLikes;
    data['views'] = this.views;
    data['likes'] = this.likes;
    data['viewers'] = this.viewers;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class OptionsDetails {
  int? id;
  String? inputLabel;
  String? inputType;
  int? selected;
  String? value;
  List<AttrOptionsEdit>? attrOptions;

  OptionsDetails({this.id, this.inputLabel, this.inputType, this.selected, this.value, this.attrOptions});

  OptionsDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    inputLabel = json['input_label'];
    inputType = json['input_type'];
    selected = json['selected'];
    value = json['value'];
    if (json['attr_options'] != null) {
      attrOptions = <AttrOptionsEdit>[];
      json['attr_options'].forEach((v) {
        attrOptions!.add(AttrOptionsEdit.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['input_label'] = inputLabel;
    data['input_type'] = inputType;
    data['selected'] = selected;
    data['value'] = value;
    if (attrOptions != null) {
      data['attr_options'] = attrOptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttrOptionsEdit {
  int? id;
  int? attributeId;
  String? name;
  String? label;
  int? selected;

  AttrOptionsEdit({this.id, this.attributeId, this.name, this.label, this.selected});

  AttrOptionsEdit.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attributeId = json['attribute_id'];
    name = json['name'];
    label = json['label'];
    selected = json['selected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['attribute_id'] = attributeId;
    data['name'] = name;
    data['label'] = label;
    data['selected'] = selected;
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
  int? productsCount;
  String? userImagePath;
  Shop? shop;
  List<Subscribers>? subscribers;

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
      this.productsCount,
      this.userImagePath,
      this.shop,
      this.subscribers});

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
    productsCount = json['products_count'];
    userImagePath = json['user_image_path'];
    shop = json['shop'] != null ? Shop.fromJson(json['shop']) : null;
    if (json['subscribers'] != null) {
      subscribers = <Subscribers>[];
      json['subscribers'].forEach((v) {
        subscribers!.add(Subscribers.fromJson(v));
      });
    }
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
    data['products_count'] = productsCount;
    data['user_image_path'] = userImagePath;
    if (shop != null) {
      data['shop'] = shop!.toJson();
    }
    if (subscribers != null) {
      data['subscribers'] = subscribers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Shop {
  int? id;
  String? shopName;
  String? shopLocation;
  String? shopPhone;
  int? userId;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Shop({this.id, this.shopName, this.shopLocation, this.shopPhone, this.userId, this.deletedAt, this.createdAt, this.updatedAt});

  Shop.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shopName = json['shop_name'];
    shopLocation = json['shop_location'];
    shopPhone = json['shop_phone'];
    userId = json['user_id'];
    deletedAt = json['deleted_at'];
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
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Subscribers {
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
  Pivot? pivot;

  Subscribers(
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
      this.userImagePath,
      this.pivot});

  Subscribers.fromJson(Map<String, dynamic> json) {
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
    pivot = json['pivot'] != null ? Pivot.fromJson(json['pivot']) : null;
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
    if (pivot != null) {
      data['pivot'] = pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  int? userId;
  int? subscriberId;

  Pivot({this.userId, this.subscriberId});

  Pivot.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    subscriberId = json['subscriber_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['subscriber_id'] = subscriberId;
    return data;
  }
}

class Category {
  int? id;
  String? name;

  Category({this.id, this.name});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name_'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_'] = name;
    return data;
  }
}

class Rates {
  int? id;
  int? productId;
  int? userId;
  String? rate;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Rates({this.id, this.productId, this.userId, this.rate, this.deletedAt, this.createdAt, this.updatedAt});

  Rates.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    userId = json['user_id'];
    rate = json['rate'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_id'] = productId;
    data['user_id'] = userId;
    data['rate'] = rate;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Mobileimages {
  int? id;
  String? imageableType;
  int? imageableId;
  String? name;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Mobileimages({this.id, this.imageableType, this.imageableId, this.name, this.deletedAt, this.createdAt, this.updatedAt});

  Mobileimages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageableType = json['imageable_type'];
    imageableId = json['imageable_id'];
    name = json['name'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['imageable_type'] = imageableType;
    data['imageable_id'] = imageableId;
    data['name'] = name;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;


    data['updated_at'] = updatedAt;
    return data;
  }
}

// ======================= get all details for details screen ==================
extension ShowDetailsProductModelEx on NewProductDetailsModel? {
  List<ProductSmallInfo> toProductSmallInfo() {
    if (this == null) return [];
    List<ProductSmallInfo> listItems = [
      // ProductSmallInfo(key: LocaleKeys.location.tr(), value: this!.location), //todo used or no
      ProductSmallInfo(key: LocaleKeys.category.tr(), value: this!.category?.name),
      ProductSmallInfo(key: LocaleKeys.subCategory.tr(), value: this!.subcategory?.name),
      ProductSmallInfo(key: LocaleKeys.brand.tr(), value: this!.brand?.name),
      ProductSmallInfo(key: LocaleKeys.subBrand.tr(), value: this!.subBrand?.name),
      // ProductSmallInfo(key: LocaleKeys.date.tr(), value: this!.createdAt?.split('T')[0]),
      ProductSmallInfo(key: LocaleKeys.date.tr(), value: this!.createdDate),

      ...?this!.options?.map((e) => ProductSmallInfo(key: e.inputLabel ?? "", value: e.getValue())),
    ].where((e) => e.value != null && e.value != '').toList();
    // int maxV = listItems.map((e) => e.key.length).reduce((value, element) => value > element ? value : element);
    // listItems = listItems.map((e) => e.copyWith(key: "${e.key}${'_' * (maxV-e.key.length)}")).toList();
    // listItems = listItems.map((e) => e.copyWith(max: maxV)).toList();
    return listItems;
  }
}

extension OptionsDetailsEx on OptionsDetails {
  String? getValue() {
    if (value != null) return value;
    return attrOptions?.where((e) => e.selected == 1).map((e) => e.label).join(',');
  }
}

class ProductSmallInfo {
  final String key;
  final String? value;
  final int max;

  ProductSmallInfo({this.max = 0, required this.key, required this.value});

  ProductSmallInfo copyWith({String? key, String? value, int? max}) {
    return ProductSmallInfo(key: key ?? this.key, value: value ?? this.value, max: max ?? this.max);
  }
}

// ======================= get all images in one list ==================
extension NewProductDetailsModelEx on NewProductDetailsModel? {
  List<NewMobileImages> toNewImages() {
    // return this?.mobileimages?.map((e) => NewMobileImages(id: e.id, name: "${this?.imagesPath}${e.name}")).toList() ?? [];
    return this?.mobileimages?.map((e) => NewMobileImages(id: e.id, name: "${e.name}")).toList() ?? [];
  }

// ===================== MAPPER ==================
  ProductModel toProductModel() {
    ProductModel p = ProductModel(
      id: this?.id,
      name: this?.name,
      location: this?.location,
      images: this?.mobileimages?.map((e) => ImagesP(name: e.name, id: e.id)).toList(),
      description: this?.description,
      price: this?.price?.toInt(),
      oldPrice: this?.oldPrice?.toInt(),
      imagesPath: this?.imagesPath,
      rate: this?.rate?.toDouble(),

      // createdAt: this?.createdAt?.split('T')[0],
      createdDate: this?.createdDate,
    );
    return p;
  }
}

class NewMobileImages {
  int? id;
  String? name;

  NewMobileImages({this.id, this.name});

  @override
  String toString() {
    return 'NewMobileImages{id: $id, name: $name}';
  }
}

// ======================= for edit screen ==================
extension AttrOptionsEditEx on AttrOptionsEdit? {
  AttrOptions toAttrOptions() => AttrOptions(attributeId: this?.id, label: this?.label, name: this?.name, id: this?.id);
}

extension OptionDeEx on OptionsDetails? {
  Option toOption() => Option(
      id: this?.id,
      inputLabel: this?.inputLabel,
      inputType: this?.inputType,
      attrOptions: this?.attrOptions?.map((e) => AttrOptions(id: e.id, name: e.name, label: e.label, attributeId: e.attributeId)).toList());
}

extension OptionsDetailsEx2 on List<OptionsDetails>? {
  List<OptionToEdit> toOptionEdit(List<Option>? listOption) {
    return this
            ?.map((e) => OptionToEdit(

                   hint2:  listOption ?.where((ee) =>e.id==ee.id ).firstOrNull?.inputLabel2 ,
                  option: e.toOption(),
                  initAttr: e.attrOptions?.where((e) => e.selected == 1).map((e) => e.toAttrOptions()).toList(),
                  initValue: e.value,
                ))
            .toList() ??
        [];
  }
}
