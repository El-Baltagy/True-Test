import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart' as ez;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/shared/functions/static_function.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/firebase_dynamic_link.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/ghanem_refactor/business_logic/add_favorite_user_cubit/add_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_state.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/my_products_repo.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat/chat_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_images_slider.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/user_products_screen/user_products_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_video_single_screen/story_video_single_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/widget/add_story_product.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/add_button_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_delete_product_dialog.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
 import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_details_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
 import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/utils/dialog_widget.dart';
import '../../../../data/models/product_model.dart';
import '../../../../main.dart';
import '../../../business_logic/new_product_details_cubit/new_product_details_cubit.dart';
import '../video_player_story/data/model/share_video_story_data_model.dart';
import '../widgets/alert_dialog_warining_delete_product.dart';
import '../widgets/product_item_grid_card.dart';

class ProductDetailsScreenV2 extends StatefulWidget {
  final String? productId;


  const ProductDetailsScreenV2({
    super.key,
    this.productId,
   });

  @override
  State<ProductDetailsScreenV2> createState() => _ProductDetailsScreenV2State();
}

class _ProductDetailsScreenV2State extends State<ProductDetailsScreenV2> {
  bool _canEdit = false;
  String productNameFromApi = ''; //;widget.product.name ?? '';
  ProductModel? productModel;
  NewProductDetailsModel? productDetailsModel;

  @override
  void initState() {
    super.initState();

    /// https://crm.kktc-buy.com/api/products
    print('widget.productId ${widget.productId}');

    callApiGetProduct();
    // newProductDetailsCubit.getRecommendedProduct();
  }

  Future callApiGetProduct() async {
    productDetailsModel = await BlocProvider.of<NewProductDetailsCubit>(context).getProductDetailsData(productId: widget.productId.toString());
  }

  @override
  Widget build(BuildContext context) {
    // return SizedBox();
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        backScreen();
      },
      child: Scaffold(
          appBar: myAppBar(context),
          body: BlocBuilder<NewProductDetailsCubit, NewProductDetailsState>(
            builder: (context, state) {
              if (state is SuccessNewProductDetailsState) {
                productModel = productDetailsModel.toProductModel();
                productNameFromApi = productDetailsModel?.name ?? '';
                _canEdit = loginResponse?.user?.id == productDetailsModel?.user?.id;
                bool isMeOwnerThisStory = loginResponse.isMe(productDetailsModel?.userId);
                // print('languageCode languageCode ${context.locale.languageCode}');
                Future.delayed(const Duration(milliseconds: 500), () {
                  if (mounted) setState(() {});
                });
               if (productDetailsModel?.expire==1) {
                 return Padding(
                   padding: EdgeInsets.only(top: 200.h),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Column(
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           SvgPicture.asset( "assets/images/Online Groceries-pana.svg"),
                           SizedBox(height: 15,),
                           Text(LocaleKeys.productShowTimeHasExpired.tr())
                         ],
                       ),
                     ],
                   ),
                 );
               }
                return Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              ProductImagesSlider(

                                images: productDetailsModel.toNewImages().map((e) => e.name ?? "").toList(),
                                //  images: productDetailsModel!.photoList!,
                                phoneNumber: productDetailsModel?.user?.phoneNumber ?? "",
                                productName: productDetailsModel?.user?.userName ?? "",
                                whatsAppNumber: productDetailsModel?.whatsNumber ?? "",
                                userId: productDetailsModel?.user?.id,
                                video: productDetailsModel?.video,
                              ),
                              StaticFunction.isShowStoryVideo(
                                      emptyStory: productDetailsModel!.stories!.isEmpty, isMeOwnerThisStory: isMeOwnerThisStory)
                                  ? Positioned(
                                      bottom: 10.h,
                                      left: context.locale.languageCode == "ar" ? 265.w : 5.w,
                                      right: context.locale.languageCode == "ar" ? 5.w : 265.w,
                                      child: storyProductWidget(productDetailsModel: productDetailsModel, isMeOwnerThisStory: isMeOwnerThisStory))
                                  : SizedBox.shrink(),
                            ],
                          ),
                          15.heightBox,
                          // if(false)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        '${productDetailsModel?.name}',
                                        style:
                                            TextStyle(fontWeight: FontWeight.bold, fontFamily: Fonts.poppins, fontSize: 16.sp, color: AppColor.black),
                                      ),
                                    ),
                                    5.widthBox,
                                    buildShareAndAddToFavWidget(state),
                                  ],
                                ),
                                3.heightBox,
                                priceInfo(state),
                                // 5.heightBox,
                                // ReadMoreText(
                                //   productDetailsModel?.description ?? "",
                                //   trimLines: 2,
                                //   colorClickableText: AppPalette.primary,
                                //   trimMode: TrimMode.Line,
                                //   trimCollapsedText: LocaleKeys.showMore.tr(),
                                //   trimExpandedText: 'Show less',
                                //   style: AppTextStyles.caption,
                                // ),
                                5.heightBox,
                                oneItemShopInfo(Icons.location_pin, productDetailsModel?.location ?? ''),
                                // ProductDetailsWidget(title:  LocaleKeys.location.tr(), subtitle: productDetailsModel?.location ?? ''),
                                5.heightBox,

                                buildUserCardNew(context, state),

                                20.heightBox,
                                Column(
                                  children: productDetailsModel
                                      .toProductSmallInfo()
                                      .map((e) => [ProductDetailsWidget(title: e.key, subtitle: e.value ?? ''), const Divider(color: AppColor.grey)])
                                      .expand((element) => element)
                                      .toList(),
                                ),
                                Text(
                                  productDetailsModel?.description ?? "",
                                  style: AppTextStyles.caption,
                                ),
                                10.heightBox,
                                buildShopCard(productDetailsModel),
                                10.heightBox,
                                recommendedProducts(),
                                60.heightBox,
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          // padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeLarge),
                          padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                          child: SizedBox(
                            height: 70,
                            child: Column(
                              children: [
                                loginResponse?.user?.id == productDetailsModel?.user?.id
                                    ? Container()
                                    : Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Row(
                                          children: [
                                            oneButton(
                                              icon: const Icon(CupertinoIcons.chat_bubble_2, color: Color(0xffffffff)),
                                              onTap: () => onTapChat(
                                                productDetailsModel!.user?.id ?? -1,
                                                productDetailsModel?.id ?? -1,
                                                UserChatInfoHead(
                                                  expire: productDetailsModel!.expire  ,
                                                  productName: productDetailsModel!.name ?? '',
                                                  userName: "${productDetailsModel!.user?.firstName} ${productDetailsModel!.user?.lastName}",
                                                  userImg: "${productDetailsModel!.user?.userImagePath}/${productDetailsModel!.user?.photo}",
                                                  productImage: productDetailsModel!.toNewImages().firstOrNull?.name,
                                                ),
                                              ),
                                              text: LocaleKeys.chat.tr(),
                                            ),
                                            10.widthBox,

                                            if (productDetailsModel?.whatsNumber != null &&
                                                // CloneSettings.useWhatsInProductDetails
                                                productDetailsModel?.allowWhats == 1)
                                              oneButton(
                                                icon: svgImage("assets/images/svg/icon_whatsapp.svg"),
                                                onTap: () => onTapWhats(productDetailsModel!.whatsNumber ?? ''),
                                                text: LocaleKeys.whatsApp.tr(),
                                              ),
                                            10.widthBox,
                                            if (productDetailsModel?.allowCall == 1)
                                              oneButton(
                                                icon: svgImage("assets/images/svg/phoneCall.svg"),
                                                onTap: () => onTapCall(productDetailsModel!.user?.phoneNumber ?? ''),
                                                text: LocaleKeys.call.tr(),
                                              ),

                                            // callButton(context, state),
                                            // 10.widthBox,
                                            // chatButton(),
                                            // 10.widthBox,
                                            // if (productDetailsModel?.whatsNumber != null) whatsAppButton(context, state),
                                          ],
                                        ),
                                      ),
                              ],
                            ),
                          ),
                        )),
                  ],
                );
              }
              // else if (state is ErrorDeleteProductState || state is ErrorNewProductDetailsState) {
              //   return const EmptyListWidget(type: EmptyListType.productDeleted);
                // if (Navigator.canPop(context)) Navigator.pop(context);
                // if (!Navigator.canPop(context)) Future.delayed(const Duration(milliseconds: 200)).then((value) =>  navigateAndFinish(widget: AppLayout(index: 0)));

                // return Container(height: double.infinity, width: double.infinity, color: Colors.white);
                // return const ErrorScreenConnection(
                //     onPressed: () {
                      // BlocProvider.of<ProductDetailsCubit>(context).getProductDetailsUser('${widget.productId}');
                    // },
                    // );
              // }
              else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          )),
    );
  }

  Widget storyProductWidget({required NewProductDetailsModel? productDetailsModel, required bool isMeOwnerThisStory}) {
    // return SizedBox();
    return GestureDetector(
      onTap: () {
        // if (!isMeOwnerThisStory) return ToastManager.warning("ssssssssssss");
        if (loginResponse.isNotHaveToken) {
          navigateToStoryVideo(productDetailsModel);
        } else if (!isMeOwnerThisStory) {
          navigateToStoryVideo(productDetailsModel);
        } else if (isMeOwnerThisStory && productDetailsModel?.stories?.isNotEmpty == true) {
          navigateToStoryVideo(productDetailsModel);
        } else {
          /// add story screen
          navigateTo(widget:   AddStoryScreen(
              productId:productDetailsModel?.id.toString() ,
              // title: productDetailsModel? .name .toString()
          )
          );
        }
      },
      child: Container(
        height: 60.h,
        width: 50.w,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          Icons.play_circle,
          color: AppColor.primary,
          size: 35.r,
        ),
      ),
    );
  }

  void navigateToStoryVideo(NewProductDetailsModel? productDetailsModel) {
    navigateTo(

                widget: StoryVideoSingleScreen(
                  isProdutDetailsScreen: true,
                storyDataModel: ShareVideoStoryDataModel(
                productId: productDetailsModel?.stories?.first.productId.toString() ?? "",
                storyId: productDetailsModel?.stories?.first.id.toString() ?? "",
                videoPath: productDetailsModel?.stories?.first.videoPath ?? "",
                userId: productDetailsModel?.stories?.first.userId,
                productName: productDetailsModel?.name ?? "",
                storyIsLike: productDetailsModel?.stories?.first.userLikes,

                /// todo change to 1 or 0 from api data
                storyLikeNumberViews: productDetailsModel?.stories?.first.views,

                /// todo change to number like views
                storyNumberViews: productDetailsModel?.stories?.first.likes.toString() ?? ""),
            isShareStory: false));
  }

  Widget recommendedProducts() {
    return BlocBuilder<NewProductDetailsCubit, NewProductDetailsState>(
      buildWhen: (p, c) => (c is SuccessRecommendedState || c is ErrorRecommendedState),
      builder: (context, state) {
        List<ProductModel> list = NewProductDetailsCubit.get(context).recommendedProduct;
        if (list.isEmpty) return const SizedBox();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: list.map((e) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ProductGridItemCard(
                  onDelete: () {},
                  productData: e,
                  type: e.userId == loginResponse?.user?.id ? ProductScreenType.filter : ProductScreenType.normal,
                  width: MediaQuery.of(context).size.width * .4,
                ),
              );
            }
                // Text("data")
                ).toList(),
          ),
        );
      },
    );
  }

  Widget buildShopCard(NewProductDetailsModel? product) {
    if (product == null || product.user?.userType != "shop") return const SizedBox();
    return Card(
      color: AppColor.white,
      elevation: 2.0,
      shadowColor: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            oneItemShopInfo(Icons.shopping_basket_outlined, product.user?.shop?.shopName),
            const SizedBox(height: 7),
            oneItemShopInfo(Icons.location_pin, product.user?.shop?.shopLocation),
            const SizedBox(height: 7),
            oneItemShopInfo(Icons.phone_android, product.user?.shop?.shopPhone),
          ],
        ),
      ),
    );
  }

  Row oneItemShopInfo(IconData icon, String? txt) => Row(children: [
        Icon(icon, color: AppColor.primary, size: 20),
        const SizedBox(width: 5),
        Expanded(
            child: Text(txt ?? '',
                textAlign: context.locale.toString().toLowerCase() == "ar" ? TextAlign.end : TextAlign.start,
                maxLines: 1,
                textDirection: TextDirection.ltr,
                overflow: TextOverflow.ellipsis)),
        // Spacer(),
      ]);

  void backScreen() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      navigateAndFinish(widget: const AppLayout(), context: context);
    }
  }

  AppBar myAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      iconTheme: Theme.of(context).iconTheme,
      backgroundColor: AppColor.white,
      title: Text(
        productNameFromApi,
        style: const TextStyle(color: AppColor.primary),
      ),
      leading: InkWell(
        onTap: () => backScreen(),
        child: const Icon(Icons.arrow_back_ios, size: 20.0, color: AppColor.primary),
      ),
      actions: [
        if (_canEdit)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: deleteIcon(),
          ),
      ],
    );
  }

  Widget buildUserCardNew(BuildContext context, SuccessNewProductDetailsState newProductDetailsState) {
    return BlocConsumer<AddFavoriteUserCubit, AddFavoriteUserState>(
      listener: (context, stateSubscribeUser) {
        if (stateSubscribeUser is AddSubscribeUserSuccessfullyState) {
          BlocProvider.of<NewProductDetailsCubit>(context).getProductDetailsData(productId: '${widget.productId}');
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: () async {
            await navigateTo(context: context, widget: UserProductsScreen(productId: productDetailsModel?.user?.id.toString()));
            // newProductDetailsCubit.getProductDetailsData(productId: widget.productId.toString());
            print("emfeofeof");
          },
          child: SizedBox(
            // color: Colors.red,
            height: 30,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  productDetailsModel?.user?.photo == null
                      ? Container(
                          width: 20.h,
                          height: 20.h,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: AppColor.primary.withOpacity(.1)),
                          child: const Icon(Icons.person, size: 20, color: AppColor.primary),
                        )
                      : Container(
                          width: 20.h,
                          height: 20.h,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image:
                                      CachedNetworkImageProvider('${productDetailsModel?.user?.userImagePath}/${productDetailsModel?.user?.photo}'),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(50)),
                        ),
                  3.widthBox,
                  Row(
                    children: [
                      5.widthBox,
                      Text(
                        '${productDetailsModel?.user?.firstName}'
                        ' ${productDetailsModel?.user?.lastName}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      10.widthBox,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("${LocaleKeys.products.tr()} :", style: const TextStyle(color: AppColor.grey)),
                          Text((productDetailsModel?.user?.productsCount ?? 0).toString(), style: const TextStyle(color: AppColor.primary)),
                        ],
                      ),
                      15.widthBox,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("${LocaleKeys.followers.tr()} :", style: const TextStyle(color: AppColor.grey)),
                          Text((productDetailsModel?.subscribersCount ?? 0).toString(), style: const TextStyle(color: AppColor.primary)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  TextStyle stylePrice = AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600, color: CloneSettings.priceColor);

  // TextStyle stylePrice = AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600);

  Widget priceInfo(SuccessNewProductDetailsState state) {
    bool isTfawod = productDetailsModel?.productPriceType == "vb";
    bool isSolid = productDetailsModel?.productPriceType == "fp";
    bool isGift = productDetailsModel?.productPriceType == "zv";
    bool isFree = ((productDetailsModel?.price ?? 0) == 0);

    // isGift = false;
    // isTfawod = false;
    // isSolid = true;
    if (isSolid) return buildPriceAndOldPriceWidget(state);
    return Row(children: [
      if (!isGift && !isFree) ...[buildPriceAndOldPriceWidget(state), const SizedBox(width: 10)],
      if (isTfawod) Text(LocaleKeys.negotiable.tr(), style: stylePrice),
      if (isGift) Text(LocaleKeys.gift.tr(), style: stylePrice),
    ]);
  }

  Widget buildPriceAndOldPriceWidget(SuccessNewProductDetailsState state) {
    return Row(
      children: [
        Text("${(productDetailsModel?.price ?? '0')} ${CloneSettings.currencyPriceEn}", style: stylePrice),
        10.widthBox,
        if ((productDetailsModel?.oldPrice ?? 0) > (productDetailsModel?.price ?? 0))
          Text(
            "${productDetailsModel?.oldPrice ?? 0} ${CloneSettings.currencyPriceEn}",
            style: TextStyle(
                color: AppColor.lightBlack,
                fontFamily: Fonts.poppins,
                fontWeight: FontWeight.w400,
                fontSize: Dimensions.fontSizeLarge,
                textBaseline: TextBaseline.ideographic,
                decoration: TextDecoration.lineThrough),
          )
      ],
    );
  }

  Row buildShareAndAddToFavWidget(SuccessNewProductDetailsState state) {
    return Row(
      children: [
        AddButtonWidget(
          child: IconButton(
              color: AppColor.primary,
              onPressed: () async {
                int id = int.tryParse(widget.productId.toString()) ?? -1;
                String img = "${productDetailsModel?.imagesPath}/${productDetailsModel?.mobileimages![0].name}";
                var firebaseDynamicLinkService = await FirebaseDynamicLinkService.createDynamicLinkProduct(id: id, img: img);

                print('firebaseDynamicLinkService');
                print(firebaseDynamicLinkService);
                await Share.share(
                  '$firebaseDynamicLinkService',
                );
              },
              icon: SvgPicture.asset(
                "assets/images/svg/share.svg",
                fit: BoxFit.scaleDown,
                color: AppColor.white,
              )),
        ),
        5.widthBox,
        if (loginResponse?.user?.id != productDetailsModel?.user?.id)
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, state) {
              WishlistCubit wishListController = WishlistCubit.get(context);
              return InkWell(
                onTap: () {
                  if (AppLocalStorage.token == null) {
                    loginFirstDialog(context);
                  } else {
                    wishListController.toggleWishAction(product: productModel ?? ProductModel());
                  }
                },
                child: AddButtonWidget(
                  child: Container(
                    child: AppLocalStorage.token == null
                        ? const Icon(
                            Icons.star_border,
                            color: AppColor.white,
                          )
                        : Icon(
                            wishListController.wishListContain(productId: int.tryParse(widget.productId.toString())) ? Icons.star : Icons.star_border,
                            color: AppColor.white,
                          ),
                  ),
                ),
              );
            },
          )
      ],
    );
  }

  SizedBox svgImage(String svg) {
    return SizedBox(
      height: 22.sp,
      width: 22.sp,
      child: SvgPicture.asset(svg, fit: BoxFit.scaleDown, color: AppColor.white),
    );
  }

  Expanded whatsAppButton(BuildContext context, SuccessNewProductDetailsState state) {
    return Expanded(
      child: CustomButton(
        buttonText: LocaleKeys.whatsApp.tr(),
        onPressed: () async {
          onTapWhats(productDetailsModel!.whatsNumber ?? '');
        },
        svgIcon: "assets/images/svg/icon_whatsapp.svg",
        height: 42.h,
        fontSize: Dimensions.fontSizeLarge,
      ),
    );
  }

  void onTapWhats(String phone) {
    if (AppLocalStorage.token == null) {
      loginFirstDialog(context);
    } else {
      launch('https://wa.me/$phone');
    }
  }

  Expanded callButton(BuildContext context, SuccessNewProductDetailsState state) {
    return Expanded(
      child: CustomButton(
        buttonText: LocaleKeys.call.tr(),
        onPressed: () => onTapCall(productDetailsModel!.user?.phoneNumber ?? ''),
        svgIcon: "assets/images/svg/phoneCall.svg",
        height: 42.h,
        fontSize: Dimensions.fontSizeLarge,
      ),
    );
  }

  Future<void> onTapCall(String phone) async {
    if (AppLocalStorage.token == null) {
      loginFirstDialog(context);
    } else {
      await callNumber(phoneNumber: phone);
    }
  }

  Widget oneButton({Widget? icon, Function()? onTap, String text = ''}) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 42.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.r),
            color: AppColor.primary,
            boxShadow: [BoxShadow(color: AppColor.black.withOpacity(0.1), offset: const Offset(0.0, 1.0), blurRadius: 2.0)],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) icon,
              const SizedBox(width: 2),
              Text(
                text,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void loginFirstDialog(BuildContext context) {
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
                      onPressed: () => navigateTo(widget: const LoginScreen()),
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

  Widget deleteIcon() => isLoadingDelete
      ? loadingWidget(const Color(0xffEE7F7F))
      : InkWell(onTap: deleteProduct, child: const Icon(Icons.delete_rounded, color: Color(0xffEE7F7F)));

  bool isLoadingDelete = false;

  void deleteProduct() async {
    if (widget.productId == null) return;
    final MyProductsRepo repoEdit = MyProductsImp();
    // int isSold = await ConfirmDialog.deleteOrSold(productNameFromApi);

    DeleteReason? reasonType = await ConfirmDialog.deleteProductReason(productNameFromApi);
    print('reasonType reasonType $reasonType');
    // if (reasonType == null) return ToastManager.warning(LocaleKeys.chooseResonDeleteProduct.tr());
    // if (reasonType == null) return openPopupWarning();
    if (reasonType == null) return;
    isLoadingDelete = true;
    var res = await repoEdit.deleteProduct(productId: widget.productId ?? "", reason: reasonType.getKey());
    res.fold(
      (l) => ToastManager.handelFailure(l),
      (r) {
        ToastManager.success(r.message ?? '');
        MyProductV2Cubit.get(context).deleteProductAfterEdit(int.tryParse(widget.productId.toString()) ?? -1);
        HomeCubit.get(context).deleteProductAfterEdit(int.tryParse(widget.productId.toString()) ?? -1);
        navigateAndFinish(context: context, widget: const AppLayout(index: 1));
      },
    );
    isLoadingDelete = false;
    setState(() {});
  }

  void openPopupWarning() {
    // print('create error: $messageSuccess');
    // ToastManager.success(messageSuccess);
    showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return const AlertDialogWariningDeleteProduct();
        });
  }

  void onTapChat(int userId, int productId, UserChatInfoHead userChatInfoHead) {
    print("start chat $userId");
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
      return;
    }
    navigateTo(context: context, widget: ChatScreen(productId: productId, toId: userId, userChatInfo: userChatInfoHead));
  }
}
