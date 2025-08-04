import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/app/services/typdef.dart';

class SavedHistory {
  bool? success;
  List<SavedSearchOne>? data;
  String? message;

  SavedHistory({this.success, this.data, this.message});

  SavedHistory.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <SavedSearchOne>[];
      json['data'].forEach((v) {
        data!.add(SavedSearchOne.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class SavedSearchOne {
  bool isHide = false;
  int? id;
  int? userId;
  int? categoryId;
  int? subCategoryId;
  int? brandId;
  int? countryId;
  int? stateId;
  int? priceMin;
  int? priceMax;
  String? location;
  String? longitude;
  String? latitude;
  int? status;
  int? activeNotify;
  String? prodcutName;
  String? createdAt;
  String? updatedAt;
  Category? category;
  Category? subcategory;
  List<Options>? options;
  // List<UserOptions>? userOptions;

  SavedSearchOne(
      {this.id,
      this.userId,
      this.categoryId,
      this.subCategoryId,
      this.brandId,
      this.countryId,
      this.stateId,
      this.priceMin,
      this.priceMax,
      this.location,
      this.longitude,
      this.latitude,
      this.status,
      this.activeNotify,
      this.prodcutName,
      this.createdAt,
      this.updatedAt,
      this.category,
      this.subcategory,
      this.options,
      // this.userOptions
      });

  SavedSearchOne.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    categoryId = json['category_id'];
    subCategoryId = json['sub_category_id'];
    brandId = json['brand_id'];
    countryId = json['country_id'];
    stateId = json['state_id'];
    priceMin = json['price_min'];
    priceMax = json['price_max'];
    location = json['location'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    status = json['status'];
    activeNotify = json['active_notify'];
    prodcutName = json['prodcut_name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    subcategory = json['subcategory'] != null ? Category.fromJson(json['subcategory']) : null;
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(Options.fromJson(v));
      });
    }
    // if (json['user_options'] != null) {
    //   userOptions = <UserOptions>[];
    //   json['user_options'].forEach((v) {
    //     userOptions!.add(UserOptions.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['category_id'] = categoryId;
    data['sub_category_id'] = subCategoryId;
    data['brand_id'] = brandId;
    data['country_id'] = countryId;
    data['state_id'] = stateId;
    data['price_min'] = priceMin;
    data['price_max'] = priceMax;
    data['location'] = location;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['status'] = status;
    data['active_notify'] = activeNotify;
    data['prodcut_name'] = prodcutName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    if (subcategory != null) {
      data['subcategory'] = subcategory!.toJson();
    }
    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    // if (userOptions != null) {
    //   data['user_options'] = userOptions!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Category {
  int? id;
  String? name;
  ImageCategory? imageCategory;
  Category({this.id, this.name,this.imageCategory});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name_'];
    imageCategory = json['images'] != null ? new ImageCategory.fromJson(json['images']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_'] = name;
    if (this.imageCategory != null) {
      data['images'] = this.imageCategory!.toJson();
    }
    return data;
  }
}


class ImageCategory {
  int? id;
  String? imageableType;
  int? imageableId;
  String? name;
  int? sort;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  ImageCategory(
      {this.id,
        this.imageableType,
        this.imageableId,
        this.name,
        this.sort,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  ImageCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageableType = json['imageable_type'];
    imageableId = json['imageable_id'];
    name = json['name'];
    sort = json['sort'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['imageable_type'] = this.imageableType;
    data['imageable_id'] = this.imageableId;
    data['name'] = this.name;
    data['sort'] = this.sort;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}


class Options {
  int? id;
  int? saveFilterId;
  int? attributeId;
  String? attributeOptionId;
  String? value;
  String? createdAt;
  String? updatedAt;

  Options({this.id, this.saveFilterId, this.attributeId, this.attributeOptionId, this.value, this.createdAt, this.updatedAt});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    saveFilterId = json['save_filter_id'];
    attributeId = json['attribute_id'];
    attributeOptionId = json['attribute_option_id']==null?null:(RegExp(r'\d+').allMatches(json['attribute_option_id'])
        .map((match) => match.group(0)!)
        .toList().toString());
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['save_filter_id'] = saveFilterId;
    data['attribute_id'] = attributeId;
    data['attribute_option_id'] = attributeOptionId;
    data['value'] = value;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class UserOptions {
  int? id;
  int? saveFilterId;
  int? attributeId;
  int? attributeOptionId;
  String? value;
  String? createdAt;
  String? updatedAt;

  UserOptions({this.id, this.saveFilterId, this.attributeId, this.attributeOptionId, this.value, this.createdAt, this.updatedAt});

  UserOptions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    saveFilterId = json['save_filter_id'];
    attributeId = json['attribute_id'];
    attributeOptionId = json['attribute_option_id'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['save_filter_id'] = saveFilterId;
    data['attribute_id'] = attributeId;
    data['attribute_option_id'] = attributeOptionId;
    data['value'] = value;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

extension SavedSearchOneEx on SavedSearchOne {
  // ======= get is enable notify ========
  bool get isNotifyEnable => activeNotify == 1;

  // ======= get sub title ========
  String get subTitle => subcategory?.name ?? '';

  // ============= to send to filter api ============
  MapRequest toRequestFilter() {
    Map<String,dynamic>map={
      "category_id": categoryId, // todo get keys from static keys
      "sub_category_id": subCategoryId,
      "brand_id": brandId,
      "longitude": longitude,
      "latitude": latitude,
      "price_min": priceMin,
      "price_max": priceMax,
      "country_id": countryId ?? DynamicWidgetsKeys.statusStaticId,
      "state_id": stateId,
      "status": status,
      "proudct_name": prodcutName,
       // "options": {for (Options p in options ?? []) p.attributeId.toString(): p.attributeOptionId},
     };
    MapRequest optionsSelect = {};
    for (Options p in options ?? []) {
       optionsSelect["options[${p.attributeId}]"]=(p.value??p.attributeOptionId).toString();
    }

    map.addAll( optionsSelect);
    return map;
  }
}
