import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/app/utils/LoadingWidget.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/no_conection/error_screens_connection.dart';
import 'package:shop/ghanem_refactor/business_logic/app_ui_cubit/app_ui_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_favorite_user_cubit/my_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_state.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/user_products_screen/user_products_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/add_button_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/add_new_product_widget_favorite.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/common_widgets/appbar_search_row.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/products_grid_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shared_states/empty_wishlist_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/translations/locale_keys.g.dart';

import 'package:shop/ghanem_refactor/new_filter/screens/widgets/products_list_wiget.dart';

import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  String? userId;
  late final WishlistCubit wishListCubit = WishlistCubit.get(context);

  @override
  void initState() {
    init();
    super.initState();
  }

  void init() {
     if (wishListCubit.wishList.total == -1) wishListCubit.getWishList();
    userId = CacheHelper.getData(key: 'UserId');

    if (userId != null) {
      BlocProvider.of<MyFavoriteUserCubit>(context, listen: false).getMyFavoriteUser('$userId');
    }
  }

   bool? isFavoriteProduct = true;
   bool? isFavoriteUser = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.black,
      // ),
      body: SafeArea(
        child: Container(
          color: AppColor.primary,
          child: Column(
            children: [
              8.heightBox,
              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  HomeCubit homeCubit = HomeCubit.get(context);
                  return AppBarSearchRow(
                      enableAppBar: true,
                      productModel: homeCubit.recommendedProduct);
                },
              ),
              15.heightBox,
              Expanded(
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  decoration: const BoxDecoration(
                      color: AppColor.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))),
                  child: Column(
                    children: [
                      5.heightBox,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.r),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration:
                          BoxDecoration(color: AppColor.shadowColor2, borderRadius: BorderRadius.all(Radius.circular(Dimensions.radiusDefault))),
                          child: Row(
                            children: [
                              Expanded(
                                  child: AddNewProductWidgetFavorite(
                                    title: LocaleKeys.myFavoriteProduct.tr(),
                                    onTap: () {
                                      setState(() {
                                        isFavoriteProduct = true;
                                        isFavoriteUser = false;
                                      });
                                    },
                                    colorBackground: isFavoriteProduct == true ? AppColor.primary : AppColor.shadowColor2,
                                    colorText: isFavoriteProduct == true ? AppColor.white : AppColor.black,
                                  )),
                              10.widthBox,
                              Expanded(
                                  child: AddNewProductWidgetFavorite(
                                    title: LocaleKeys.myFavoriteUser.tr(),
                                    onTap: () {
                                      setState(() {
                                        isFavoriteProduct = false;
                                        isFavoriteUser = true;
                                      });
                                    },
                                    colorBackground: isFavoriteUser == true ? AppColor.primary : AppColor.shadowColor2,
                                    colorText: isFavoriteUser == true ? AppColor.white : AppColor.black,
                                  )),
                            ],
                          ),
                        ),
                      ),
                      Visibility(
                        visible: isFavoriteProduct ?? false,
                        child: buildItems(),
                      ),
                      Visibility(visible: isFavoriteUser ?? false, child: buildUsers()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Expanded buildUsers() {
    return Expanded(
      child: AppLocalStorage.token == null
          ? const EmptyListWidget(type: EmptyListType.usersFav) // todo المفروض يقوله سجل دخول
          : BlocConsumer<MyFavoriteUserCubit, MyFavoriteUserState>(
              listener: (BuildContext context, notificationState) async {
                _handleFavoriteUserListener(context, notificationState);
              },
              builder: (context, notificationState) {
                if (notificationState is MyFavoriteUserSuccessfullyState) {
                   if (notificationState.myFavoriteResponseModel != null) {
                    return notificationState.myFavoriteResponseModel!.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: notificationState.myFavoriteResponseModel!.length,
                              // physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => UserProductsScreen(
                                        productId: notificationState.myFavoriteResponseModel![index].user!.id.toString(),
                                      ),
                                    ));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                    child: Card(
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                      elevation: 3.0,
                                      color: AppColor.white,
                                      shadowColor: AppColor.white,
                                      child: Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: SizedBox(
                                          height: 85,
                                          child: Row(
                                            children: [
                                              notificationState.myFavoriteResponseModel![index].user!.photo == null
                                                  ? UTI.noImageProduct()
                                                  : Padding(
                                                      padding: const EdgeInsets.all(5.0),
                                                      child: Container(
                                                          width: 55.h,
                                                          height: 65.h,
                                                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                                                          child: CachedNetworkImage(
                                                            fit: BoxFit.cover,
                                                            imageUrl: '${notificationState.myFavoriteResponseModel![index].user?.userImagePath}/'
                                                                '${notificationState.myFavoriteResponseModel![index].user!.photo}',
                                                            placeholder: (context, url) =>
                                                                const Center(child: CircularProgressIndicator(color: AppColor.primary)),
                                                            errorWidget: (context, url, error) => UTI.noImageProduct(),
                                                          )),
                                                    ),
                                              5.widthBox,
                                              Expanded(
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Text(
                                                          '${notificationState.myFavoriteResponseModel![index].user!.firstName}',
                                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                                        ),
                                                        5.widthBox,
                                                        Text(
                                                          '${notificationState.myFavoriteResponseModel![index].user!.lastName}',
                                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                                        ),
                                                      ],
                                                    ),
                                                    12.heightBox,
                                                    Row(
                                                      children: [
                                                        Text(
                                                          '${notificationState.myFavoriteResponseModel![index].user!.productsCount}',
                                                          overflow: TextOverflow.ellipsis,
                                                          style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 13),
                                                        ),
                                                        5.widthBox,
                                                        Text(
                                                          LocaleKeys.products.tr(),
                                                          overflow: TextOverflow.ellipsis,
                                                          style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 13),
                                                        ),
                                                      ],
                                                    ),
                                                    // 10.heightBox,
                                                    // RatingWidget(rate: 5),
                                                    5.heightBox,
                                                  ],
                                                ),
                                              ),
                                              5.widthBox,
                                              Padding(
                                                padding: const EdgeInsets.all(5.0),
                                                child: Row(
                                                  children: [
                                                    Card(
                                                      shadowColor: AppColor.white,
                                                      elevation: 2.0,
                                                      color: AppColor.white,
                                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                      child: SizedBox(
                                                        width: 40.h,
                                                        height: 40.h,
                                                        child: Center(
                                                          child: IconButton(
                                                              color: AppColor.white,
                                                              onPressed: () async {
                                                                print('favorite user');
                                                                print(notificationState.myFavoriteResponseModel![index].user!.id);

                                                                BlocProvider.of<MyFavoriteUserCubit>(context).deleteSubscribeUser(
                                                                    notificationState.myFavoriteResponseModel![index].user!.id.toString());
                                                              },
                                                              icon: const Icon(
                                                                Icons.favorite,
                                                                color: AppColor.primary,
                                                              )),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 5.h,
                                                    ),
                                                    AddButtonWidget(
                                                      child: IconButton(
                                                          color: AppColor.primary,
                                                          onPressed: () async {
                                                            await callNumber(
                                                                phoneNumber:
                                                                    '${notificationState.myFavoriteResponseModel![index].user!.phoneNumber}');
                                                          },
                                                          icon: SvgPicture.asset(
                                                            "assets/images/svg/phoneCall.svg",
                                                            fit: BoxFit.scaleDown,
                                                            color: AppColor.white,
                                                          )),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        : const EmptyListWidget(type: EmptyListType.usersFav);
                  }
                } else if (notificationState is MyFavoriteUserErrorState) {
                  LoadingWidget(
                    data: '${notificationState.error}',
                  );
                }
                return ShimmerHelper().buildProductShimmer();
              },
            ),
    );
  }

  Expanded buildItems() {
    return Expanded(
      child: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          return SingleChildScrollView(
            physics: (!wishListCubit.wishList.loadingProducts && (wishListCubit.wishList.products.isEmpty || AppLocalStorage.token == null))
                ? const NeverScrollableScrollPhysics()
                : null,
            child: Column(
              children: [
                wishListCubit.wishList.loadingProducts
                    ? buildLoading()
                    : wishListCubit.wishList.products.isEmpty || AppLocalStorage.token == null
                        ? const EmptyListWidget(type: EmptyListType.productFav)
                        : BlocBuilder<AppUiCubit, AppUiState>(
                            builder: (context, state) {
                              AppUiCubit appUICubit = AppUiCubit.get(context);
                              return SingleChildScrollView(
                                child: Column(
                                  children: [
                                    15.heightBox,
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: Dimensions.paddingSizeDefault,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            LocaleKeys.myFavoriteProduct.tr(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppTextStyles.poppinsMedium
                                                .copyWith(color: AppColor.primary, fontWeight: FontWeight.normal, fontFamily: Fonts.poppins),
                                          ),
                                          InkWell(
                                            onTap: appUICubit.toggleView,
                                            child: Icon(appUICubit.isGrid ? Icons.list_sharp : Icons.grid_view_sharp, color: AppColor.primary),
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.heightBox,
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: Dimensions.paddingSizeDefault,
                                      ),
                                      child: appUICubit.isGrid
                                          ? ProductsGridWidget(products: wishListCubit.wishList.products)
                                          : ProductListWidget(products: wishListCubit.wishList.products),
                                    ),
                                    25.heightBox,
                                  ],
                                ),
                              );
                            },
                          ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildLoading() => ShimmerHelper().buildProductShimmer();

  void _handleFavoriteUserListener(BuildContext context, MyFavoriteUserState state) {
    if (state is SubscribeUserErrorState) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        animType: AnimType.rightSlide,
        btnOkText: LocaleKeys.ok.tr(),
        btnCancelText: LocaleKeys.cancel.tr(),
        title: LocaleKeys.error.tr(),
        desc: state.error,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    } else if (state is SubscribeUserSuccessfullyState) {
      // CustomFlutterToast(state.loginModel?.user?.token);
      // CustomFlutterToast(state.loginModel?.user?.userName);
      // CustomFlutterToast(state.loginModel?.user?.phoneNumber);
      // CustomFlutterToast(state.loginModel?.user?.userEmail);
      //  CacheHelper().setToken('${state.loginModel?.user?.token}');
      init();
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const AppLayout()));
    }
  }
}
