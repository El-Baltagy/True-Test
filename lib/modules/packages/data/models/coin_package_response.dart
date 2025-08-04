class AllPackagesModel {
  List<AllPackageResponseModel>? data;

  AllPackagesModel({this.data});

  AllPackagesModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <AllPackageResponseModel>[];
      json['data'].forEach((v) {
        data!.add(AllPackageResponseModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AllPackageResponseModel {
  String? name;
  String? price;
  String? googlePayId;
  String? image;
  String? details;
  String? applePayId;
  int? coinsNumber;
  int? subscribe;
  int? id;

  AllPackageResponseModel({this.id,this.name, this.price,this.details,this.applePayId,this.subscribe,this.googlePayId});

  AllPackageResponseModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    price = json['price'];
    subscribe = json['subscribe'];
    coinsNumber = json['coins_number'];
    image = json['image'];
    details = json['details'];
    googlePayId = json['google_pay_id'];
    applePayId = json['apple_pay_id'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['price'] = price;
    data['id'] = id;
    data['image'] = image;
    data['subscribe'] = subscribe;
    data['details'] = details;
    data['coins_number'] = coinsNumber;
    data['apple_pay_id'] = applePayId;
    data['google_pay_id'] = googlePayId;
    return data;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is AllPackageResponseModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
