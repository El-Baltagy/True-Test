import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';

class DynamicPriceInfoController extends NormalDynamicController<PriceTypeInfo?> {
  final Function(PriceTypeModel? priceModel)? onChangePriceModel;

  DynamicPriceInfoController({
    this.onChangePriceModel,
    required super.isRequired,
    super.dataAsFilterTitle,
    super.initData,
    super.onChange,
  }) : super(
          type: WidgetType.priceInfo,
          dataAsString: (t) => "",
          key: DynamicWidgetsKeys.currencyInfo,
        );

  late bool _isCurrencyReq = isRequired;
  bool showCurrency = true;
  String? priceAsString;

  // =========== override ===========
  @override
  bool isValid() {
    String? v = validateTextFieldPriceType("");
    String? v2 = validateTextFieldPriceCode("");
    return v == null && v2 == null;
  }

  @override
  Map<String, dynamic> get getValues => {key: currentData};

  @override
  Future init() async {
    // setBusy(true);
    // items = await getData(currentParentId); // todo الحتة دي خطر كبير هتستهلك نت بكميات كبيرة لو الميثود مش بتعمل كاش
    // setBusy(false);
    super.init();
  }

  // =========== privet ===========
  bool isHaveStarPriceType(){
    if (!isRequired   ) return false;
    return true;
  }
  String? validateTextFieldPriceType(String? txt) {
    if (!isRequired) return null;
    if (currentData?.priceTypeModel == null) return LocaleKeys.requiredField.tr();
    return null;
  }

  bool isHaveStarPriceCode(){
    if (!isRequired || !_isCurrencyReq ) return false;
    return true;
  }
  String? validateTextFieldPriceCode(String? txt) {
    // return null;
    currentData ??= PriceTypeInfo(currencyCode: null, priceTypeModel: null);
    print(priceAsString?.isEmpty);
    print(priceAsString);
    // if (!isRequired || !_isCurrencyReq) return null;
    if (currentData?.currencyCode != null) return null;
    if (currentData?.priceTypeModel?.value == "vb" && (priceAsString?.isNotEmpty ?? false)) return LocaleKeys.requiredField.tr();
    if (currentData?.priceTypeModel?.value == "fp" && (priceAsString?.isNotEmpty ?? false)) return LocaleKeys.requiredField.tr();


    if (!isRequired || !_isCurrencyReq) return null;
    if (currentData?.currencyCode == null) return LocaleKeys.requiredField.tr();
    return null;
  }

  void onChangePriceTypeLocal(PriceTypeModel? v) {
    if (onChangePriceModel != null) onChangePriceModel!(v);
    onChangePriceTypeToHide(v);
    currentData ??= PriceTypeInfo(currencyCode: null, priceTypeModel: null);
    currentData?.priceTypeModel = v;
    if (onChange != null) onChange!(currentData);
  }

  void onChangeCurrencyCodeLocal(CurrencyInfo? v) {
    currentData?.currencyCode = v;
    if (onChange != null) onChange!(currentData);
  }

  void onChangePriceTypeToHide(PriceTypeModel? priceModel) async {
    print("onChangePriceType ${priceModel?.title}");

    if (priceModel?.value == "fp") {
      _isCurrencyReq = true;
      showCurrency = true;
    } else if (priceModel?.value == "vb") {
      _isCurrencyReq = true;
      showCurrency = true;
    } else {
      _isCurrencyReq = false;
      showCurrency = false;
      currentData?.currencyCode = null;
    }
    notifyListeners();
  }
}

class PriceTypeInfo {
  CurrencyInfo? currencyCode;
  PriceTypeModel? priceTypeModel;

  PriceTypeInfo({required this.currencyCode, required this.priceTypeModel});
}
