import 'package:flutter/cupertino.dart';
import 'package:shop/app/constants/api_keys.dart';
 import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/states.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_catigory.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/requests/request_builder.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/my_products_repo.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_control_repo.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_delete_product_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/base_edit_filter.dart';

import '../../data/models/filter/options.dart';

class EditScreenViewModel {
  final Function() _refresh;
  final int _productID;
  final ProductDataRepo _repo = ProductDataCache();
  final ProductControlRepo _repoAdd = ProductControlImp();
  final MyProductsRepo _repoEdit = MyProductsImp();
  final int _categoryId;

  late final NewProductDetailsModel _product;

  EditScreenViewModel(this._productID, this._categoryId, this._refresh);

  EditState currentState = EditState.done;
  late BaseEditData editData;
  late ValueNotifier<int>? topNotifier;

  void init() async {
    await reBuildForm();
  }

  dispose(){
    topNotifier?.dispose();
  }
  Future<List<Option>> _getOptions() async => (await _repo.getOptions(_categoryId ?? -1)).fold((l) => [], (r) => r.data ?? []);

  Future<void> reBuildForm() async {
    _changeState(EditState.loading);
    await Future.delayed(const Duration(milliseconds: 500)); // سيبها عشان بتظبط مشكلة انه بيعمل cache
    final productFuture = _getProductDetails(); // run some await in same time
    final optionFuture = _getOptions();
    final brandesFuture = _getBrandes();
    List<Option>? _options = await optionFuture;
    List<Brandee>? brandes = await brandesFuture;
    NewProductDetailsModel? tempProduct = await productFuture;
    if (tempProduct == null || brandes == null) {
      _changeState(EditState.error);
      return;
    }
    _product = tempProduct;
    topNotifier=_product.is_active==1?null:ValueNotifier<int>(_product.isTop??0);

    Categoree currentCategory = Categoree(id: _categoryId, name: _product.category?.name);

    editData = BaseEditData(
      category: currentCategory,
      options: _product.options.toOptionEdit(_options),
      onChangePriceModel: onChangePriceType,
      onChangeBrandee: onChangeBrandee,

      useBrand: brandes.isNotEmpty,
      oldData: _oldData,
    );
    onChangePriceType((editData.priceType.currentData as PriceTypeInfo).priceTypeModel);
    _changeState(EditState.done);
  }

  BaseEditInitData get _oldData {
    // PriceTypeModel priceTypeModel = PriceTypeModel(value: _product.productPriceType ?? "fp");
    PriceTypeModel priceType = PriceTypeModel(value: _product.productPriceType ?? "fp");
    CurrencyInfo? currencyInfo = CurrencyChangeScreen.locals.where((e) => e.code == _product.currency).firstOrNull;

    PriceTypeInfo priceTypeModel = PriceTypeInfo(priceTypeModel: priceType, currencyCode: currencyInfo);
    return BaseEditInitData(
      video:_product.video ,
      initDesc:_product.initDesc ,
      is_top: _product.isTop,
      package_id:_product.package_id,
      is_active: _product.is_active,
      categoree: Categoree(id: _product.category?.id, name: _product.category?.name ?? ""),
      subCategory: SubCategory(id: _product.subcategory?.id, name: _product.subcategory?.name ?? ""),
      stateResponse: _product.status == null ? null : StateResponse(id: _product.state?.id, name: _product.state?.name ?? ""),
      brandee: _product.brand == null ? null : Brandee(id: _product.brand?.id, name: _product.brand?.name ?? ""),
      productName: _product.name == null ? null : _product.name ?? "",
      price: _product.originalPrice == null ? null : (_product.originalPrice ?? 0).toString(),
      oldPrice: _product.originalOldPrice == null ? null : (_product.originalOldPrice ?? (_product.originalPrice ?? 0)).toString(),
      description: _product.description == null ? null : _product.description ?? "",
      images: _product.toNewImages(),
      /// phone number from profile user data or login data

      phoneNumber: _product.phone_number ?? "",
      /// phone number active or not active () => value 1 => active , 0 => not active on details product screen
      phoneNumberActiveNotActive: _product.allowCall,
      /// whats app active or not active () => value 1 => active , 0 => not active on details product screen
      whatsActiveNotActive: _product.allowWhats,
      location: CustomLocationData(
          name: _product.location ?? "", late: double.tryParse(_product.latitude ?? "0") ?? 0, long: double.tryParse(_product.longitude ?? "0") ?? 0),
      whats: _product.whatsNumber?.substring(DynamicWidgetsKeys.staticCode.length) ?? "",
      status: _product.status == null ? null : Status(value: _product.status ?? 0),
      priceType: priceTypeModel,
      subBrandee: _product.subBrand == null ? null : Brandee(id: _product.subBrand?.id, name: _product.subBrand?.name ?? ""),
    );
  }

  Future<List<Brandee>?> _getBrandes() async => (await _repo.getBrands(_categoryId)).fold((l) => null, (r) => r.data);

  Future<NewProductDetailsModel?> _getProductDetails() async =>
      (await MyProductsImp().detailsProducts(_productID.toString())).fold((l) => null, (r) => r);

  void _changeState(EditState state) {
    currentState = state;
    _refresh();
  }

  Future onConfirmForm(Map<String, dynamic> data, context) async {
    print('-------------------- from FilterV2ViewModel => onConfirm --------------------\n $data\n\n');
    print("========================================================================\n\n");

    if (!_checkDataIsOk(data)) return;
    data["category_id"] = _product.category?.id;
    Map<String, dynamic> request = await AddProductRequest.fromMap(data);
    request['product_id'] = _product.id;
    if(topNotifier!=null){
      request['is_top'] = topNotifier!.value; //se
    }//set product id before sending data


    print('-------------------- from FilterV2ViewModel => onConfirm --------------------\n $request\n\n');
    print("========================================================================\n\n");

    var res = await _repoAdd.editProduct(request);
    res.fold((l) => ToastManager.handelFailure(l), (r) {
      ToastManager.success(r.message ?? "");
      MyProductV2Cubit.get(context).updateProductAfterEdit(r);
      HomeCubit.get(context).updateProductAfterEdit(r);
      MyProductV2Cubit.get(context).getMyProductsIndex = 1;
      MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true);
      navigateAndFinish(context: context, widget: const AppLayout(index: 1));
    });
  }

  // List<BaseDynamicWidgetController> get getAllControllers => editData.toList();
  List<(int, dynamic)> get getAllControllers  => editData.toList();


  bool isLoadingDelete = false;

  void deleteProduct(context) async {
    // int isSold = await ConfirmDialog.deleteOrSold(_product.name ?? '');
    DeleteReason? reasonType = await ConfirmDialog.deleteProductReason(_product.name ?? '');
    if(reasonType == null) return;
    isLoadingDelete = true;
    _refresh();
    var res = await _repoEdit.deleteProduct(productId: _productID.toString(), reason: reasonType.getKey());
    res.fold(
      (l) {
        print('ToastManager.handelFailure $l');
        ToastManager.handelFailure(l);
      },
      (r) {
        ToastManager.success(r.message ?? '');
        MyProductV2Cubit.get(context).deleteProductAfterEdit(_productID);
        HomeCubit.get(context).deleteProductAfterEdit(_productID);
        if (  HomeCubit.get(context).recommendedProduct.map((e) => e.id).toList().contains(
            _productID
        ) ) {
          HomeCubit.get(context).recommendedProduct.removeWhere((e) => e.id== _productID) ;
        }
        navigateAndFinish(context: context, widget: const AppLayout(index: 1));
      },
    );
    isLoadingDelete = false;
    _refresh();
  }

  bool _checkDataIsOk(Map<String, dynamic> data) {
    // check if old price < new price
    double newPrice = double.tryParse(data[DynamicWidgetsKeys.price].toString()) ?? 0;
    double oldPrice = double.tryParse(_product.price.toString()) ?? 0;
    // double oldPrice = double.tryParse(data["${DynamicWidgetsKeys.markAsApiKey}original_old_price"].toString()) ?? 0;
    print('newPrice newPrice $newPrice');
    print('oldPrice oldPrice $oldPrice');
    print('oldPrice oldPrice ${_product.oldPrice}');
    print('oldPrice oldPrice ${_product.originalOldPrice}');
    /// todo: hide oldPrice on this screen
    // if (oldPrice < newPrice) {
    //   ConfirmDialog.showYouCantConfirmPrice();
    //   return false;
    // }
    return true;
  }

  void onChangePriceType(PriceTypeModel? priceModel) async {
    print("onChangePriceType ${priceModel?.title}");

    if (priceModel?.value == "fp") {
      editData.price.isRequired = true;
      editData.oldPrice.isRequired = true;

      editData.price.hideMe(false);
      editData.oldPrice.hideMe(false);
    } else if (priceModel?.value == "vb") {
      editData.price.isRequired = false;
      editData.oldPrice.isRequired = false;

      editData.price.hideMe(false);
      editData.oldPrice.hideMe(false);
    } else {
      editData.price.isRequired = false;
      editData.oldPrice.isRequired = false;
      editData.price.hideMe(true);
      editData.oldPrice.hideMe(true);
    }
    _refresh();
  }

  void onChangeBrandee(Brandee? brandee) {
    if (brandee?.id == null) return;
    SingleDynamicController<Brandee> subBrand = editData.subBrand as SingleDynamicController<Brandee>;
    subBrand.changeParentId(brandee?.id ?? -1);
  }
}

enum EditState { loading, done, error }
