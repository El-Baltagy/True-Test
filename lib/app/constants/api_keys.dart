import 'package:shop/aaa_clone/clone_settengs.dart';

class DynamicWidgetsKeys {
  // ======= normal textField =========
  static const name = "name";
  static const price = "price";
  static const old_price = "old_price";
  static const oldPrice = "original_old_price";
  static const whats_number = "whats_number";
  static const phone_number = "phone_number";
  static const description = "description";
  static const location = "location";
  static const currencyInfo = "currencyInfo";
  static const year = "year";

  // =========== categories ===========
  static const category_id = "category_id";
  static const sub_category_id = "sub_category_id";

  static const country_id = "country_id";
  static const state_id = "state_id";
  static const brand_id = "brand_id";
  static const sub_brand_id = "sub_brand_id";

  static const images = "images";
  static const story = "story";
  static const video = "video";
  static const imagesDeleted = "del_images";
  static const imagesSort = "imagesSort";
  static const status = "status";
  static const productPriceType = "product_price_type";
  static const allow_whats = "allow_whats";
  static const allow_call = "allow_call";

  static const statusStaticId = 2; // [static now] todo
  static get staticCode => CloneSettings.staticCodeContry;

  static String optionValueFlag = String.fromCharCodes([5, 69, 0]);
  static String optionFlag = String.fromCharCodes([2, 4, 1]);

  /// لو حابب تضيف key معين ويتعمله pars in request builder استخدم الرمز ده في اول المفتاح غير كدا request builder مش هيشوفه
  static String markAsApiKey = String.fromCharCodes([3, 2, 2]);
}
