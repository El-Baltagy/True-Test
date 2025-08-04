import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_state.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/common_widgets/appbar_search_row.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_delete_product_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/add_edit_filter/views/edit_screen/edit_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

import '../../../../ghanem_refactor/new_filter/screens/widgets/product_item_grid_card.dart';

class MyProductsScreen extends StatefulWidget {
  const MyProductsScreen({super.key});
  static getRequiredFunctionAtInit(){
    MyProductV2Cubit myProductV2Cubit=  MyProductV2Cubit.get(navigatorKey.currentContext!);
    if (myProductV2Cubit.myProducts == null) {
      myProductV2Cubit.getMyProductsIndex = 1;
      myProductV2Cubit.geMyProductsData(page: 1, getSub: true);
    }
  }
  @override
  State<MyProductsScreen> createState() => _MyProductsScreenState();
}

class _MyProductsScreenState extends State<MyProductsScreen> {

  late MyProductV2Cubit myProductV2Cubit= MyProductV2Cubit.get(context);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    MyProductsScreen.getRequiredFunctionAtInit();
  }
  @override
  void dispose() {
    // TODO: implement initState
    _refreshController.dispose();
    super.dispose();
   }
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  @override
  Widget build(BuildContext context) {
    // return ;
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: AppColor.primary,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  HomeCubit homeCubit = HomeCubit.get(context);
                  return appBar(homeCubit);
                },
              ),
              Expanded(
                child: Column(
                  children: [
                    10.heightBox,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: BlocConsumer<MyProductV2Cubit, MyProductV2State>(
                        listener: (context, state) {},
                        builder: (context, state) {
                          return Text(
                            '${MyProductV2Cubit.get(context).getUserSub} ${LocaleKeys.followers.tr()}',
                            style: const TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
                          );
                        },
                      ),
                    ),
                    10.heightBox,
                    // if(false)
                    Expanded(
                      child: Transform.translate(
                        offset: const Offset(0, 1), // Offset(0, 1) => to remove green line
                        child: Container(
                          // height: MediaQuery.of(context).size.height,
                          decoration: const BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
                          ),
                          child: SmartRefresher(
                            physics: const ScrollPhysics(),
                            controller: _refreshController,
                            onRefresh: () => MyProductV2Cubit.get(context).onRefresh(_refreshController),
                            onLoading: () {
                              if(MyProductV2Cubit.get(context).myProducts?.isEmpty == true) return;
                              MyProductV2Cubit.get(context).onLoading(_refreshController);
                            },
                             enablePullDown:      true,

                            enablePullUp: (myProductV2Cubit.myProducts??[]).isEmpty?false:
                            ! MyProductV2Cubit.get(context).isLastPage(),
                            footer: UTI.customFooter2(isLastPage: MyProductV2Cubit.get(context).isLastPage),
                            // footer:SizedBox.shrink(),
                            child: SingleChildScrollView(
                              physics: ScrollPhysics(),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  10.heightBox,
                                  // todo تقريبا البتاعة دي مش شغالة
                                  AppLocalStorage.token != null ?
                                      BlocBuilder<MyProductV2Cubit, MyProductV2State>(
                                          builder: (context, state) {

                                            // if (  state is LoadMyProductDataState) {
                                            if ((myProductV2Cubit.myProducts??[]).isEmpty == true && state is LoadMyProductDataState) {
                                              return ShimmerHelper().buildProductShimmer();
                                            }
                                            if ((myProductV2Cubit.myProducts??[]).isEmpty == true && state is SuccessMyProductDataState) {
                                              return Padding(
                                                padding:EdgeInsets.only(top: 120.h),
                                                child:dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found")
                                              );
                                            }
                                            if ((myProductV2Cubit.myProducts??[]).isEmpty == true && state is! LoadMyProductDataState) {
                                              return Padding(
                                                  padding:EdgeInsets.only(top: 120.h),
                                                  child:dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found")
                                              );
                                              // return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                            }
                                            if (state is ErrorMyProductDataState) {
                                              return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                            }
                                            dynamic Function()? x (ProductModel item){
                                              if (item.expire==1) {
                                                showNotification(context, item.id??-1, item .name ?? '');

                                              }  else{
                                                navigateTo(
                                                    context: context, widget: EditScreen(
                                                    productId: item.id, categoryID: item.category?.id));
                                              }
                                              return null;
                                            }
                                            return ListCardsWidget<ProductModel>(
                                              listItems: myProductV2Cubit.myProducts ?? [],
                                              title: LocaleKeys.myProducts.tr(),
                                              key: Key('1'),
                                              widgetGrid: (item) => ProductGridItemCard(
                                                  productData: item,
                                                  type: ProductScreenType.myProduct,
                                                  onDelete: () async => onDelete(context, item.id, item.name),
                                                  onEdit: () => x(item)    ,
                                                  width: MediaQuery.of(context).size.width * 0.46),
                                              widgetList: (item) => ProductListItemCard(
                                                productData: item,
                                                onDelete: () async => onDelete(context, item.id, item.name),
                                                onEdit: () =>x(item)   ,
                                                type: ProductScreenType.myProduct,
                                                width: MediaQuery.of(context).size.width * .4,
                                              ),
                                            );
                                          },
                                        )
                                      : Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            SizedBox(height: 35.h),
                                            SvgPicture.asset("assets/images/svg/product_quality.svg",
                                                fit: BoxFit.fill, height: MediaQuery.of(context).size.height * .3),
                                            SizedBox(height: 35.h),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 20),
                                              child: Text(
                                                LocaleKeys.canAddNewProduct.tr(),
                                                textAlign: TextAlign.center,
                                                style: AppTextStyles.poppinsRegular.copyWith(
                                                  color: AppColor.lightBlack,
                                                  fontFamily: Fonts.poppins,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: Dimensions.fontSizeDefault,
                                                ),
                                              ),
                                            ),
                                            5.heightBox,
                                          ],
                                        ),
                                  // 15.heightBox,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Column appBar(HomeCubit homeCubit) {
    return Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
      8.heightBox,
      AppBarSearchRow(productModel: homeCubit.recommendedProduct),
      // AppLocalStorage.token != null
      //     ? Column(
      //         children: [
      //           10.heightBox,
      //
      //             Padding(
      //               padding: EdgeInsets.symmetric(horizontal: 10.sp),
      //               child: AddNewProductWidget(
      //                 colorBackground: AppPalette.white,
      //                 colorText: AppPalette.primary,
      //               ),
      //             ),
      //         ],
      //       )
      //     : Container(),
    ]);
  }

  void onDelete(BuildContext context, productId, productName) async{
    DeleteReason? reasonType = await ConfirmDialog.deleteProductReason(productName);
    if(reasonType == null) return;

    if (mounted) {
      MyProductV2Cubit.get(context)
          .deleteProductItem(context, productId: productId.toString(), reason: reasonType.getKey());
    }
    // howDialog(
    //     context: context,
    //     builder: (context) => Dialog(
    //           backgroundColor: Colors.white,
    //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
    //           alignment: Alignment.bottomCenter,
    //           insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
    //           child: BlocConsumer<MyProductV2Cubit, MyProductV2State>(
    //             listener: (context, state) {
    //               if (state is LoadDeleteProductState) {}
    //               if (state is SuccessDeleteProductState) {
    //                 ToastManager.success(state.successMessage.toString());
    //                 Navigator.pop(context);
    //
    //                 MyProductV2Cubit.get(context).myProducts.clear();
    //                 MyProductV2Cubit.get(context).getMyProductsIndex = 1;
    //                 MyProductV2Cubit.get(context).geMyProductsData(page: 1);
    //               }
    //             },
    //             builder: (context, state) {
    //               return CustomDialogWidget(
    //                 msgStyle: const TextStyle(height: 2),
    //                 title: LocaleKeys.areYouSureYouWantToDeleteThisProduct.tr(),
    //                 msg: productName,
    //                 titleStyle: const TextStyle(
    //                   color: Colors.blueGrey,
    //                   overflow: TextOverflow.ellipsis,
    //                 ),
    //                 actions: state is LoadDeleteProductState
    //                     ? [
    //                         const Center(
    //                           child: CircularProgressIndicator(),
    //                         )
    //                       ]
    //                     : [
    //                         Padding(
    //                           padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
    //                           child: IconsButton(
    //                             onPressed: () async {
    //                               DeleteReason? reasonType = await ConfirmDialog.deleteProductReason(productName);
    //                               if (mounted) {
    //                                 MyProductV2Cubit.get(context)
    //                                     .deleteProductItem(context, productId: productId.toString(), reason: reasonType.getKey());
    //                               }
    //                             },
    //                             text: LocaleKeys.delete.tr(),
    //                             // color: Colors.transparent,
    //                             shape: OutlineInputBorder(
    //                                 borderSide: const BorderSide(color: AppPalette.black),
    //                                 borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
    //                             textStyle: const TextStyle(color: Colors.black),
    //                             padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
    //                           ),
    //                         ),
    //                         Padding(
    //                           padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
    //                           child: IconsButton(
    //                             onPressed: () {
    //                               MyProductV2Cubit.get(context).deleteProductItem(context, productId: productId.toString(), reason: "0"); // todo gg
    //                             },
    //                             text: LocaleKeys.productSold.tr(),
    //                             // iconData: Icons.done,
    //                             color: AppPalette.primary,
    //                             textStyle: const TextStyle(color: Colors.white),
    //                             shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
    //                             padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
    //                             // iconColor: Colors.white,
    //                           ),
    //                         ),
    //                       ],
    //                 customView: Dialogs.holder,
    //                 color: Colors.white,
    //               );
    //             },
    //           ),
    //         ));
  }
}
