import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/firebase_dynamic_link.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/business_logic/add_favorite_user_cubit/add_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/user_products_cubit/user_products_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/user_products_cubit/user_products_state.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../modules/app_layout/views/app_layout.dart';
import '../../../../modules/puplic/widgets/custom_app_bar_widget2_.dart';
import '../../../../modules/puplic/widgets/custom_app_bar_widget_.dart';
import '../widgets/product_item_grid_card.dart';

class UserProductsScreen extends StatefulWidget {
  final String? productId;

  const UserProductsScreen({
    super.key,
    required this.productId,
  });

  @override
  State<UserProductsScreen> createState() => _UserProductsScreenState();
}

class _UserProductsScreenState extends State<UserProductsScreen> {
  final RefreshController _refreshController = RefreshController(initialRefresh: false);
  String imageUser =
      'https://img.freepik.com/free-photo/excited-man-celebrating-victory-rejoicing-making-fist-pump-gesture-winning-looking-satisfied-saying-yes-achieve-goal-standing-light-turquoise-wall_1258-23890.jpg?w=1060&t=st=1660172869~exp=1660173469~hmac=0ed5bff0eaf4351e4f8be5777ffbcc142793655b001ccf3f66e9743a45634605';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loginResponse = LoginModel().fromString(CacheHelper.getData(key: "loginResponse"));
    UserProductsCubit.get(context).userProducts.clear();
    UserProductsCubit.get(context).geUserProductsData(productId: widget.productId.toString(), page: 1, getSub: true);
  }

  back() {
    // print('back back back back back back${Navigator.canPop(context)}');
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      navigateReplaceTo(widget: const AppLayout());
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        back();
      },
      child: Scaffold(
        // backgroundColor: AppColor.primary,
        appBar: CustomAppBarWidget(
          backgroundColor: AppColor.primary,
          fontColor: AppColor.white,
          iconColor: AppColor.white,
          title: LocaleKeys.userProducts.tr(),
          onTap: () => back(),
        ),
        body: SafeArea(
          child: SmartRefresher(
            controller: _refreshController,
            onRefresh: () async {
              await UserProductsCubit.get(context).onRefresh(productId: widget.productId.toString());
              _refreshController.refreshCompleted();
            },
            onLoading: () async {
              await UserProductsCubit.get(context).onLoading(productId: widget.productId.toString());
              _refreshController.loadComplete();
            },
            enablePullDown: true,
            enablePullUp: (
                (    int.tryParse(UserProductsCubit.get(context).productMeta.currentPage.toString() )??0)<
                    (    int.tryParse(UserProductsCubit.get(context).productMeta.lastPage.toString() )??0)
            )&&(    int.tryParse(UserProductsCubit.get(context).productMeta.currentPage.toString() )??0)!=0,
            footer: CustomFooter(
              builder: (BuildContext context, LoadStatus? mode) {
                Widget? body;
                if (mode == LoadStatus.loading) {
                  body = const CircularProgressIndicator();
                }
                // else if (FilterCubit.get(context).myProductUserResponseModel!.meta!.currentPage >=
                //     FilterCubit.get(context).myProductUserResponseModel!.meta!.lastPage) {
                //   body = Text(
                //     "",
                //     style: TextStyle(
                //       color: Colors.grey,
                //     ),
                //   );
                // }
                return SizedBox(
                  height: 55.0,
                  child: Center(child: body),
                );
              },
            ),
            child: BlocBuilder<UserProductsCubit, UserProductsState>(builder: (context, state) {
              var userProductsCubit = UserProductsCubit.get(context);
              if (userProductsCubit.userProducts.isEmpty && state is LoadUserProductsDataState) {
                return ShimmerHelper().buildProductShimmer();
              }
              if (userProductsCubit.userProducts.isEmpty && state is SuccessUserProductsDataState) {
                return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
              }
              if (state is ErrorUserProductsDataState) {
                return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
              }
              var listDate = UserProductsCubit.get(context).userProducts[0].user?.createdAt?.split(' ');
              var dateCreate = listDate![0].trim();
              return Container(
                color: AppColor.primary,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 10.heightBox,
                      // Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 15.h),
                      //   child: Row(
                      //     children: [
                      //       GestureDetector(
                      //         onTap: () => back(),
                      //         child: Icon(
                      //           Icons.arrow_back_ios,
                      //           color: AppColor.white,
                      //           size: 25.sp,
                      //         ),
                      //       ),
                      //       Expanded(
                      //         child: Center(
                      //           child: AutoSizeText(
                      //             LocaleKeys.userProducts.tr(),
                      //             style: Theme.of(context)
                      //                 .textTheme
                      //                 .displayMedium!
                      //                 .copyWith(color: AppColor.white, fontWeight: FontWeight.w400, fontSize: 15.0),
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // CustomAppBarWidget2(
                      //   backgroundColor: AppColor.primary,
                      //   fontColor: AppColor.white,
                      //   iconColor: AppColor.white,
                      //   title: LocaleKeys.userProducts.tr(), onTap: () => back(),
                      // ),
                      15.heightBox,
                      buildUserWidgetInfo(dateCreate),
                      10.heightBox,
                      Transform.translate(
                        offset: const Offset(0, 1),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              10.heightBox,
                              ListCardsWidget<ProductModel>(
                                listItems: userProductsCubit.userProducts,
                                title: "${LocaleKeys.showingResults.tr()} ${userProductsCubit.productMeta.total??0} ${LocaleKeys.userProducts.tr()}",
                                widgetGrid: (item) => ProductGridItemCard(
                                  productData: item,
                                  type: ProductScreenType.filter,
                                  width: MediaQuery.of(context).size.width * 0.43,
                                  onDelete: () {},
                                ),
                                widgetList: (item) => ProductListItemCard(
                                  productData: item,
                                  type: ProductScreenType.filter,
                                  width: MediaQuery.of(context).size.width * .4,
                                  onDelete: () {},
                                ),
                              )

                              // 15.heightBox,
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget buildUserWidgetInfo(String dateCreate) {
    return BlocConsumer<AddFavoriteUserCubit, AddFavoriteUserState>(
      listener: (context, stateSubscribeUser) {
        if (stateSubscribeUser is AddSubscribeUserSuccessfullyState) {
          UserProductsCubit.get(context).userProducts.clear();
          UserProductsCubit.get(context).geUserProductsData(productId: widget.productId.toString(), page: 1);
        }
      },
      builder: (context, stateFavoriteUser) {
        AddFavoriteUserCubit myFavoriteUserCubit = AddFavoriteUserCubit.get(context);
        return GestureDetector(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.h),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UserProductsCubit.get(context).userProducts[0].user?.photo == null
                        ? Container(
                            width: 40.h,
                            height: 42.h,
                            decoration: BoxDecoration(
                                image: DecorationImage(image: CachedNetworkImageProvider(imageUser), fit: BoxFit.cover),
                                borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                          )
                        : Container(
                            width: 48.h,
                            height: 50.h,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: CachedNetworkImageProvider('${UserProductsCubit.get(context).userProducts[0].user?.userImagePath}/'
                                        '${UserProductsCubit.get(context).userProducts[0].user?.photo}'),
                                    fit: BoxFit.cover),
                                borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                          ),
                    8.widthBox,
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        2.heightBox,
                        Text(
                          '${UserProductsCubit.get(context).userProducts[0].user?.firstName}'
                          ' ${UserProductsCubit.get(context).userProducts[0].user?.lastName}',
                          style: const TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
                        ),
                        3.heightBox,
                        Row(
                          children: [
                            Text(
                              '${LocaleKeys.memberSince.tr()} $dateCreate',
                              // '${LocaleKeys.memberSince.tr()}',
                              style: const TextStyle(color: AppColor.white, fontFamily: Fonts.poppins, fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                            35.widthBox,
                            Text(
                              '${UserProductsCubit.get(context).getUserSub} ${LocaleKeys.followers.tr()}',
                              style: const TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        loginResponse?.user?.id == UserProductsCubit.get(context).userProducts[0].user!.id
                            ? buildShareCard(context)
                            : Padding(
                                padding: EdgeInsets.only(
                                  top: 3.h,
                                ),
                                child: Row(
                                  children: [
                                    Card(
                                      shadowColor: AppColor.white,
                                      elevation: 0.0,
                                      color: AppColor.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                      child: SizedBox(
                                          width: 35.h,
                                          height: 35.h,
                                          child: stateFavoriteUser is AddSubscribeUserLoadingState
                                              ? const Center(
                                                  child: SizedBox(
                                                      width: 25,
                                                      height: 25,
                                                      child: CircularProgressIndicator(
                                                        color: AppColor.primary,
                                                      )))
                                              : Center(
                                                  child: IconButton(
                                                  color: AppColor.white,
                                                  onPressed: () async {
                                                    if (AppLocalStorage.token == null) {
                                                      buildLoginFirstDialog(context);
                                                    } else {
                                                      if (UserProductsCubit.get(context).userProducts[0].isSubscriber == true) {
                                                        myFavoriteUserCubit.deleteSubscribeUser(
                                                            '${UserProductsCubit.get(context).userProducts[0].user?.id.toString()}');
                                                      } else if (UserProductsCubit.get(context).userProducts[0].isSubscriber == false) {
                                                        print("add to subscribe");
                                                        myFavoriteUserCubit
                                                            .addSubscribeUser(UserProductsCubit.get(context).userProducts[0].user!.id.toString());
                                                      }
                                                    }
                                                  },
                                                  icon: UserProductsCubit.get(context).userProducts[0].isSubscriber == true
                                                      ? const Icon(
                                                          Icons.favorite,
                                                          color: AppColor.primary,
                                                        )
                                                      : const Icon(
                                                          Icons.favorite_border,
                                                          color: AppColor.primary,
                                                        ),
                                                ))),
                                    ),
                                    3.widthBox,
                                    Card(
                                      shadowColor: AppColor.white,
                                      elevation: 0.0,
                                      color: AppColor.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                      child: SizedBox(
                                        width: 35.h,
                                        height: 35.h,
                                        child: Center(
                                          child: IconButton(
                                              color: AppColor.primary,
                                              onPressed: () async {
                                                if (AppLocalStorage.token == null) {
                                                  buildLoginFirstDialog(context);
                                                } else {
                                                  print('phone user');

                                                  await callNumber(
                                                      phoneNumber: '${UserProductsCubit.get(context).userProducts[0].user?.phoneNumber}');
                                                }
                                              },
                                              icon: SvgPicture.asset(
                                                "assets/images/svg/phoneCall.svg",
                                                fit: BoxFit.scaleDown,
                                                color: AppColor.primary,
                                              )),
                                        ),
                                      ),
                                    ),
                                    3.widthBox,
                                    buildShareCard(context)
                                  ],
                                ),
                              ),
                        7.heightBox,
                      ],
                    ),
                    const Spacer(),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Card buildShareCard(BuildContext context) {
    return Card(
      shadowColor: AppColor.white,
      elevation: 0.0,
      color: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      child: SizedBox(
        width: 35.h,
        height: 35.h,
        child: Center(
          child: IconButton(
              color: AppColor.primary,
              onPressed: () async {
                var firebaseDynamicLinkService = await FirebaseDynamicLinkService.createDynamicLinkUser2(
                  productId: UserProductsCubit.get(context).userProducts[0].id.toString(),
                  userId: UserProductsCubit.get(context).userProducts[0].user?.id.toString(),
                  photo: UserProductsCubit.get(context).userProducts[0].user?.photo.toString(),
                  // userImagePath: UserProductsCubit.get(context).userProducts[0].user?.userImagePath.toString(),
                );

                print('firebaseDynamicLinkService');
                print(firebaseDynamicLinkService);
                await Share.share(
                  '$firebaseDynamicLinkService',
                );
              },
              icon: SvgPicture.asset(
                "assets/images/svg/share.svg",
                fit: BoxFit.scaleDown,
                color: AppColor.primary,
              )),
        ),
      ),
    );
  }

  void buildLoginFirstDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) => Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
              alignment: Alignment.bottomCenter,
              insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
              child: CustomDialogWidget(
                msgStyle: const TextStyle(height: 2),
                title: LocaleKeys.youHaveToLoginFirst.tr(),
                msg: LocaleKeys.loginAndSellBuy.tr(),
                titleStyle: const TextStyle(
                  color: Colors.blueGrey,
                  overflow: TextOverflow.ellipsis,
                ),
                actions: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: IconsButton(
                      onPressed: () async {
                        // addProductCubit.deleteProductItem(context,productId: product.id.toString(),isSold: '0');
                        Navigator.pop(context);
                      },
                      text: LocaleKeys.cancel.tr(),
                      // color: Colors.transparent,
                      shape: OutlineInputBorder(
                          borderSide: const BorderSide(color: AppColor.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                      textStyle: const TextStyle(color: Colors.black),
                      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: IconsButton(
                      onPressed: () {
                        //  addProductCubit.deleteProductItem(context,productId: product.id.toString(),isSold: '1');
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoginScreen()));
                      },
                      text: LocaleKeys.login.tr(),
                      // iconData: Icons.done,
                      color: AppColor.primary,
                      textStyle: const TextStyle(color: Colors.white),
                      shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
                      // iconColor: Colors.white,
                    ),
                  ),
                ],
                customView: Dialogs.holder,
                color: Colors.white,
              ),
            ));
  }
}
