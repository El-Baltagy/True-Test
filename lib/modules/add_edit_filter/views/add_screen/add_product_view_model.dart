import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/requests/request_builder.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_control_repo.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/base_add_data.dart';

import '../../../../ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import '../../../../ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import '../../../../ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import '../../../../ghanem_refactor/new_filter/screens/video_player_story/data/cubit/story_cubit/story_cubit.dart';
import '../../../../ghanem_refactor/new_filter/screens/widgets/common_widgets/dialogs/success_dialog.dart';
import '../../../../translations/locale_keys.g.dart';
import '../../../app_layout/cubit/app_layout_cubit/app_layout_cubit.dart';
import '../../dynamic_widgets/payment/billing_manager.dart';

class AddCategoryViewModel {
  final Function() _refresh;
  final ProductDataRepo _repo = ProductDataCache();
  final ProductControlRepo _repoAdd = ProductControlImp();

  Categoree _currentCategory;

  AddCategoryViewModel(this._currentCategory, this._refresh );

  bool isBodyLoading = false;
  late ValueNotifier<bool> notifierLoadingPay;
  void init() async {
    notifierLoadingPay=ValueNotifier<bool>(false);
    await reBuildForm();
  }
  void disopose(){
    filterData.images.dispose();
    notifierTop.dispose();
    notifierLoadingPay.dispose();
  }

  Future<void> reBuildForm() async {
    _setBodyBusy(true);
    await Future.delayed(const Duration(milliseconds: 500)); // سيبها عشان بتظبط مشكلة انه بيعمل cache
    final optionFuture = _getOptions(); // run 2 await in same time
    final brandesFuture = _getBrandes();
    List<Option> options = await optionFuture;
    List<Brandee> brandes = await brandesFuture;

    filterData = BaseAddData(
      category: _currentCategory,
      options: options,
      onChangeCategory: _onChangeCategoryId,
      onChangePriceModel: onChangePriceType,
      onChangeBrandee: onChangeBrandee,
      useBrand: brandes.isNotEmpty
    );
    notifierTop=ValueNotifier<int>(0);
    _setBodyBusy(false);
  }
  late ValueNotifier<int> notifierTop ;
  Future<List<Option>> _getOptions() async => (await _repo.getOptions(_currentCategory.id ?? -1)).fold((l) => [], (r) => r.data ?? []);

  Future<List<Brandee>> _getBrandes() async => (await _repo.getBrands(_currentCategory.id ?? -1)).fold((l) => [], (r) => r.data ?? []);

  void _setBodyBusy(bool busy) {
    isBodyLoading = busy;
    _refresh();
  }

  late BaseAddData filterData = BaseAddData(category: Categoree(id: -1, name: "STATIC"),
      options: [], onChangeCategory: _onChangeCategoryId);

  Future onConfirmForm(Map<String, dynamic> data, context) async {
  Map<String, dynamic> newdata=Map<String, dynamic>();
  newdata=data;
    print('-------------------- from FilterV2ViewModel => onConfirm --------------------\n $data\n\n');
  newdata["category_id"] = _currentCategory.id;

    if (newdata["price"] == null || newdata["price"].toString().isEmpty) newdata["price"] = "0";
    Map<String, dynamic> request = await AddProductRequest.fromMap(newdata);
    print('-------------------- from FilterV2ViewModel => onConfirm --------------------\n $request\n\n');
    request["is_top"] = notifierTop.value.toString();
    print('request is..........................................\n\n\n\n\n');
    print(request);


    var res = await _repoAdd.addProduct(request);
    res.fold((l) => ToastManager.handelFailure(l), (r) async {
     //  if (Platform.isIOS) {
     //    AppLayoutCubit.get(context).onItemTapped(1, context);
     //    navigateAndFinish(widget: ProductDetailsScreenV2(productId: r.data!.productId.toString()));
     // return ;
     //  }
     //  if (newdata["price"] != "0" &&false) {
     //    await  BillingManager.instance.getAllPackages() ;
     //
     //    if (BillingManager.instance.products.isNotEmpty) {
     //      SuccessAlertDialog.showSuccessDialougeOnAddAds(context,
     //        title: LocaleKeys.paymentPrompt.tr() .replaceAllMapped( RegExp(r'\\(\d+)'),
     //                (match) =>BillingManager.instance.products.
     //            firstWhere((e) => e.id==
     //                BillingManager.instance.allPackages!.data!.firstWhere((e) => e.id==r.data!.packageId).googlePayId).price  ),
     //        height: 260.h,
     //        txtButton1:  LocaleKeys.payNow.tr(),
     //        isLoadingPay:notifierLoadingPay ,
     //        onTapButton1: () async {
     //          notifierLoadingPay.value=true;
     //          await BillingManager.instance.pay(
     //            packageId:r.data!.packageId,
     //            productID:r.data!.productId.toString() ,
     //            callBackAction:(p0) async{
     //              notifierLoadingPay.value=false;
     //              if(p0){
     //                ToastManager.success(r.message ?? "");
     //                MyProductV2Cubit.get(context).getMyProductsIndex = 1;
     //                MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true );
     //                HomeCubit.get(context).getRecommendedData(page: 1) ;
     //              }
     //              MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true);
     //              StoryCubit.get(context).myProductWithoutStoryResponseListModel = null;
     //              // disopose();
     //              popIfUCan();
     //              await Future.delayed(const Duration(milliseconds: 1));
     //
     //
     //              navigateAndFinish(widget: const AppLayout( index: 1 ));
     //            } ,
     //          );
     //
     //        },
     //        txtButton2: LocaleKeys.payLater.tr(),
     //      );
     //
     //    }
     //  }  else{

         MyProductV2Cubit.get(context).getMyProductsIndex = 1;
         AppLayoutCubit.get(context).onItemTapped(1, context);
         Future.wait([
         MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true ),
        HomeCubit.get(context).getRecommendedData(page: 1)
         ]).whenComplete(() {
           ToastManager.success(r.message ?? "");
           navigateAndFinish(widget: ProductDetailsScreenV2(productId: r.data!.productId.toString()));
         } );



      // }


    });
  }

  // List get getAllControllers => [];
  List<(int, dynamic)> get getAllControllers => filterData.toList();

  void _onChangeCategoryId(Categoree? category) {
    _currentCategory = category ?? Categoree();
    reBuildForm();
  }

  void onChangePriceType(PriceTypeModel? priceModel) async {
    print("onChangePriceType ${priceModel?.title}");

    if (priceModel?.value == "fp") {
      filterData.price.isRequired = true;

      filterData.price.hideMe(false);
    } else if (priceModel?.value == "vb") {
      filterData.price.isRequired = false;

      filterData.price.hideMe(false);
    } else {
      filterData.price.isRequired = false;

      filterData.price.hideMe(true);
    }
    _refresh();
  }

  void onChangeBrandee(Brandee? brandee) {
    if (brandee?.id == null) return;
    SingleDynamicController<Brandee> subBrand = filterData.subBrand as SingleDynamicController<Brandee>;
    print("brandee?.id");
    print(brandee?.id);
    subBrand.changeParentId(brandee?.id ?? -1);
  }
}
