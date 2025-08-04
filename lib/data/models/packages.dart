

class AllPackages {
  List<Package>? data;

  AllPackages({
    this.data,
  });

  factory AllPackages.fromJson(Map<String, dynamic> json) => AllPackages(
    data: json["data"] == null ? [] : List<Package>.from(json["data"]!.map((x) => Package.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Package {
  int? id;
  String? name;
  String? details;
  String? image;
  String? price;
  dynamic coinsNumber;
  String? googlePayId;
  String? applePayId;
  int? subscribe;

  Package({
    this.id,
    this.name,
    this.details,
    this.image,
    this.price,
    this.coinsNumber,
    this.googlePayId,
    this.applePayId,
    this.subscribe,
  });

  factory Package.fromJson(Map<String, dynamic> json) => Package(
    id: json["id"],
    name: json["name"],
    details: json["details"],
    image: json["image"],
    price: json["price"],
    coinsNumber: json["coins_number"],
    googlePayId: json["google_pay_id"],
    applePayId: json["apple_pay_id"],
    subscribe: json["subscribe"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "details": details,
    "image": image,
    "price": price,
    "coins_number": coinsNumber,
    "google_pay_id": googlePayId,
    "apple_pay_id": applePayId,
    "subscribe": subscribe,
  };
}
