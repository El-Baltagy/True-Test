class NotificationResponse {
  List<NotificationOne>? data;
  Meta? meta;

  NotificationResponse({this.data, this.meta});

  NotificationResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <NotificationOne>[];
      json['data'].forEach((v) {
        data!.add(NotificationOne.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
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

class NotificationOne {
  int? id;
  String? title,image;
  String? details;
  int? productId,subscribeId;
  Prodcut? prodcut;
  int? isRead;
  String? type;

  String? createdAt;

  NotificationOne({
    this.id,
    this.subscribeId,
    this.image,
    this.title, this.details, this.productId, this.prodcut, this.isRead, this.type,   this.createdAt});

  NotificationOne.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    image = json['images'];
    subscribeId = json['subscribe_id'];
    details = json['details'];
    productId = json['product_id'];
    prodcut = json['prodcut'] != null ? Prodcut.fromJson(json['prodcut']) : null;
    isRead = json['is_read'];
    type = json['type'];

    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['images'] = image ;
    data['subscribe_id'] = subscribeId;
    data['title'] = title;
    data['details'] = details;
    data['product_id'] = productId;
    if (prodcut != null) {
      data['prodcut'] = prodcut!.toJson();
    }
    data['is_read'] = isRead;
    data['type'] = type;

    data['created_at'] = createdAt;
    return data;
  }
}

class Prodcut {
  int? id;
  String? name;
  List<Images>? images;

  Prodcut({this.id, this.name, this.images});

  Prodcut.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  int? id;
  String? imageableType;
  int? imageableId;
  String? name;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Images({this.id, this.imageableType, this.imageableId, this.name, this.deletedAt, this.createdAt, this.updatedAt});

  Images.fromJson(Map<String, dynamic> json) {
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

class Meta {
  int? currentPage;
  int? from;
  int? lastPage;
  String? path;
  int? perPage;
  int? to;
  int? total;

  Meta({this.currentPage, this.from, this.lastPage, this.path, this.perPage, this.to, this.total});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    from = json['from'];
    lastPage = json['last_page'];
    path = json['path'];
    perPage = json['per_page'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    data['from'] = from;
    data['last_page'] = lastPage;
    data['path'] = path;
    data['per_page'] = perPage;
    data['to'] = to;
    data['total'] = total;
    return data;
  }
}

extension NotificationOneEx on NotificationOne? {
  bool getIsTypeRenew() => this?.type == "Renew";

  bool getIsTypeFilter() => this?.type == "Filter";

  bool getIsTypeNew() => this?.type == "New";
  bool getIsTypeMsg() => this?.type?.toLowerCase() == "msg";

  String? getFirstImgUrl() {

    return this!.prodcut?.images?.firstOrNull?.name??this!.image;
  }
}
