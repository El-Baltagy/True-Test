import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/app/services/compress_file.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/images_picker_widget2/images_picker_controller2.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';

class AddProductRequest {
  AddProductRequest._();

  static Future<MapRequest> fromMap(MapRequest map) async {
    MapRequest request = {};

    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.name, "name"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.price, "price"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.price, "old_price"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.description, "description",isNotEnableNull: false));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.category_id, "category_id"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.sub_category_id, "sub_category_id"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.state_id, "state_id"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.brand_id, "brand_id"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.sub_brand_id, "sub_brand_id"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.status, "status"));
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.productPriceType, "product_price_type"));
    /// phone number key
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.phone_number, "phone_number"));
    /// whats app active or not active () => value 1 => active , 0 => not active on details product screen
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.allow_whats, "allow_whats"));
    /// phone number active or not active () => value 1 => active , 0 => not active on details product screen
    request.addAll(_handelOneKey(map, DynamicWidgetsKeys.allow_call, "allow_call"));
    String? whatNum = map[DynamicWidgetsKeys.whats_number];
    if (whatNum?.isNotEmpty ?? false) request["whats_number"] = DynamicWidgetsKeys.staticCode + whatNum;
    // if (whatNum?.isNotEmpty ?? false) request.addAll(_handelOneKey(map, DynamicWidgetsKeys.staticCode + whatNum, "whats_number"));

    request["country_id"] = DynamicWidgetsKeys.statusStaticId;

    request.addAll(_handelLocation(map)); // location
    request.addAll(_handelPriceInfo(map));
    // price info
    request.addAll(_handelOptions(map));
    request.addAll(_handelCustomKeys(map));
    request.addAll(await _handelImages(map, true));
    request.addAll(await _handelVideo(map));

    print('whatNum whatNum $whatNum');
    return request;
  }

  static MapRequest _handelOneKey(MapRequest map, String key, String apiKey,{bool isNotEnableNull=true}) {
    if (map.containsKey(key)) {
      if ((map[key] == null || map[key].toString().isEmpty)&&isNotEnableNull) return {};
      return {apiKey: map[key]};
    }
    return {};
  }

  static MapRequest _handelLocation(MapRequest map) {
    if (!map.containsKey(DynamicWidgetsKeys.location)) return {};
    if (map[DynamicWidgetsKeys.location] is! CustomLocationData) return {};
    CustomLocationData? locationData = map[DynamicWidgetsKeys.location];
    if (locationData!.name == "" && locationData.late == 0) return {};
    return {
      "location": locationData.name,
      "latitude": locationData.late.toString(),
      "longitude": locationData.long.toString(),
      if (locationData.distance != null) "distance": locationData.distance,
    };
  }

  static MapRequest _handelPriceInfo(MapRequest map) {
    if (!map.containsKey(DynamicWidgetsKeys.currencyInfo)) return {};
    if (map[DynamicWidgetsKeys.currencyInfo] is! PriceTypeInfo) return {};
    PriceTypeInfo? data = map[DynamicWidgetsKeys.currencyInfo];
    // if (locationData!.name == "" && locationData.late == 0) return {};
    return {
      if (data?.priceTypeModel?.value != null) "product_price_type": data?.priceTypeModel?.value,
      if (data?.currencyCode?.code != null) "currency": data?.currencyCode?.code,
    };
  }

  static Future<MapRequest> _handelImages(MapRequest map, bool compress) async {
    var dataFile = [];
    if (!map.containsKey(DynamicWidgetsKeys.images) && !map.containsKey(DynamicWidgetsKeys.imagesDeleted)) return {};
    List<File?>? images = map[DynamicWidgetsKeys.images];
    for (var element in images ?? []) {
      if (element != null) {
        if (compress) element = await CompressImage.compressImage(element);
        var s = await MultipartFile.fromFile(
          element.path,
          filename: element.path.split('/').last,
        );
        dataFile.add(s);
      }
    }

    var deleted = [];
    if (map.containsKey(DynamicWidgetsKeys.imagesDeleted)) deleted = map[DynamicWidgetsKeys.imagesDeleted];
    SortInfo? sortInfo = map[DynamicWidgetsKeys.imagesSort];

    return {
      "images[]": dataFile,
      if (deleted.isNotEmpty) "del_images": "[${deleted.join(',')}]",
      if (sortInfo != null) "newOrderImages[]": "[${sortInfo.sortedFiles.join(',')}]",
      if (sortInfo != null) "oldOrderImages": sortInfo.sortedApi,
    };
  }

  static Future<MapRequest> _handelVideo(MapRequest map) async {
    if (!map.containsKey(DynamicWidgetsKeys.video)) return {};
    File? video = map[DynamicWidgetsKeys.video];
    if (video == null) return {};
    var s = await MultipartFile.fromFile(
      video.path,
      filename: video.path.split('/').last,
    );

    return {DynamicWidgetsKeys.video: s};
  }

  static MapRequest _handelOptions(MapRequest map) {
    MapRequest optionsText = {};
    MapRequest optionsSelect = {};

    for (String key in map.keys) {
      if (key.contains(DynamicWidgetsKeys.optionValueFlag)) {
        String newKey = key.substring(DynamicWidgetsKeys.optionValueFlag.length);
        if (map[key] != null && map[key].toString().isNotEmpty) optionsText[newKey] = map[key];
      }
    }
    for (String key in map.keys) {
      if (key.contains(DynamicWidgetsKeys.optionFlag)) {
        String newKey = key.substring(DynamicWidgetsKeys.optionFlag.length);
        // optionsSelect[newKey] = map[key] ;
        if (map[key] != null && map[key].toString().isNotEmpty) optionsSelect[newKey] = "[${map[key]}]";
      }
    }

    MapRequest data = {};
    // if (optionsText.isNotEmpty) data["user_options"] = optionsText;
    // if (optionsSelect.isNotEmpty) data["options"] = optionsSelect;
    // print("wasd1999");
    // print("optionsText is :${optionsText.toString()}" );
    // print("optionsSelect is :${optionsSelect.toString()}" );
    //
    if(optionsText.isNotEmpty){
      optionsText.forEach((key, value) {
        data["options[$key]"]=value.toString();
      });
    }
    if(optionsSelect.isNotEmpty){
      optionsSelect.forEach((key, value) {
        data["options[$key]"]=value.toString();
      });
    }
    print(data.toString() );


    return data;
  }

  static MapRequest _handelCustomKeys(MapRequest map) {
    MapRequest data = {};
    map.forEach((key, value) {
      if (key.contains(DynamicWidgetsKeys.markAsApiKey)) {
        if (value != null && value.toString().isNotEmpty) {
          String correctKey = key.substring(DynamicWidgetsKeys.markAsApiKey.length);
          data[correctKey] = value;
        }
      }
    });
    return data;
  }
}
