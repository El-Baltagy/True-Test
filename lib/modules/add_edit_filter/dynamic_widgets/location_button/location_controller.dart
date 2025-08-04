import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/translations/locale_keys.g.dart';
import '../../../../app/services/google_maps_2.dart';

class DynamicLocationButtonController extends NormalDynamicController<CustomLocationData?> {
  bool isLoadingLocation = false;
  final bool showDistance;

  DynamicLocationButtonController({
    this.showDistance = false,
    required super.isRequired,
    super.initData,
    String Function(CustomLocationData? data)? super.dataAsFilterTitle,
    String? key,
  }) : super(
          dataAsString: (t) => t?.name ?? "",
          type: WidgetType.locationButton,
          key: key ?? DynamicWidgetsKeys.location,
        );

  // ============= override =============
  @override
  bool isValid() {
    String? v = validateTextField(currentData?.name);
    return v == null;
  }

  @override
  void setCurrentDataAndUpdate(CustomLocationData? value) {
    print('currentData currentData $value');
    print('currentData currentData ${currentData?.name}');
    textEditingController.clear();
    super.setCurrentDataAndUpdate(value);
  }

  @override
  Future init() {
    if (currentData != null) textEditingController.text = currentData?.name ?? "";
    return super.init();
  }

  @override
  Map<String, dynamic> get getValues => {DynamicWidgetsKeys.location: currentData};

// ============= privet =============
  TextEditingController textEditingController = TextEditingController();

  void onTapLocation(context) => getLocationFromGoogle(context);

  void getLocationFromGoogle(context) {
    LatLng? initValue;
    if (currentData?.long != null && currentData?.late != null) initValue = LatLng(currentData!.late!, currentData!.long!);
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        child: MapSample2(onConfirm: _setLocationAndName, initLatLng: initValue,showDistance: showDistance,initDistance: currentData?.distance),
      ),
    );
  }

  Future<void> _setLocationAndName(double lat, double long, String location,double? distance) async {
    currentData ??= CustomLocationData();
    currentData?.long = long;
    currentData?.late = lat;
    currentData?.name = location;
    currentData?.distance = distance;
    textEditingController.text = currentData?.name ?? "";
  }

  bool isHaveStar(){
    if (!isRequired) return false;
    return true;
  }
  String? validateTextField(String? txt) {
    if (!isRequired) return null;
    if (currentData?.late == null || currentData?.long == null) return LocaleKeys.youMustChooseLocation.tr();
    return null;
  }
}

// ================================================
class CustomLocationData {
  double? late;
  double? long;
  String? name;
  double? distance;

  CustomLocationData({this.late, this.long, this.name, this.distance});

  void printInfo() => print('LocationData{late: $late, long: $long, name: $name, distance: $distance}');
}
