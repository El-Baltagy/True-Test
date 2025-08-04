import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_state.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/pay_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_star.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/utils/app_size_boxes.dart';

import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/helpers/cache_helper.dart';
import '../../../../app/utils/components.dart';

class ProductGridItemCard extends StatelessWidget {
  final double width;
  final ProductScreenType type;
  final ProductModel productData; // todo replace this
  final AllStoryVideoResponseModel? allStoryVideoResponseModel; // todo replace this
  final Function()? onDelete;
  final Function()? onEdit;
  final Function()? onTap;

  const ProductGridItemCard(
      {super.key, required this.width, required this.productData, this.type = ProductScreenType.normal, this.onDelete,
        this.allStoryVideoResponseModel, this.onEdit, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: InkWell(
        onTap: () {
          if (onTap != null) {
            onTap!();
          }  else{
            if (productData.expire==1) {
              showNotification(context, productData.id??-1, productData .name ?? '');
            }  else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProductDetailsScreenV2(productId: productData.id.toString())));

            }


          } },
        child: Container(height: 195.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            boxShadow: [
              BoxShadow(
                color: AppColor.shadowColor2.withOpacity(.5),
                spreadRadius: 0.7,
                blurRadius: 2,
                offset: const Offset(2, 2), // changes position of shadow
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                child: Stack(
                  children: <Widget>[
                    Container(
                      height: 135.h,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        color: Colors.white,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        child: productData.photoList.isEmpty
                            ? UTI.noImageProduct()
                            : CachedNetworkImage(
                          fit: BoxFit.cover,
                          height: 135.h,
                          width: MediaQuery.of(context).size.width,
                          imageUrl: productData.photoList[0],
                          placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppColor.primary)),
                          errorWidget: (context, url, error) => UTI.noImageProduct(),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          buildDiscountWidget(context),
                          if (type == ProductScreenType.normal) buildAddFavoriteIcon(),
                          if (type == ProductScreenType.myProduct)
                            ...[
                              buildEditIcon(),
                              // if( productData.is_active==0)
                              //   ...[
                              //     const Spacer(),
                              //     PayWidget(packageId: productData.package_id?? 0,
                              //       productID: productData.id.toString() ,
                              //     ),
                              //   ]
                            ]

                        ],
                      ),
                    ),
                  ],
                ),
              ),
              5.heightBox,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        productData.name??'',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.poppinsMedium.copyWith(color: AppColor.lightBlack, fontWeight: FontWeight.w500),
                      ),
                    ),
                    buildPrice(),
                  ],
                ),
              ),
              /// todo: check description is null or not null
              if(productData.description?.isNotEmpty == true)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Text(
                  productData.description ?? "",
                  style: AppTextStyles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: 10.h,)
              // if (type == ProductScreenType.myProduct)
              //   DeleteAndEditButtonMyProduct(
              //     onDelete: onDelete,
              //     onEdit: onEdit,
              //   ),
            ],
          ),
        ),
      ),
    );
  }



  Text buildPrice() {
    String price = "${productData.price} ${CloneSettings.currencyPriceEn}";
    if (productData.productPriceType == "zv") price = LocaleKeys.gift.tr();
    return Text(
      price,
      // style: AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600, fontSize: Dimensions.fontSizeSemiSmall),
      style: TextStyle(color: CloneSettings.priceColor, fontFamily: Fonts.poppins, fontWeight: FontWeight.w600, fontSize: Dimensions.fontSizeLarge),
    );
  }

  SizedBox buildDiscountWidget(BuildContext context) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (productData.oldPrice != null && productData.proTax > 0.0)
            Container(
              padding: const EdgeInsets.all(3.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3.r),
                color: productData.proTax > 0.0 ? AppColor.discountColor : null,
                boxShadow: const [
                  BoxShadow(
                    color: AppColor.shadowColor,
                    spreadRadius: 0.7,
                    blurRadius: 3,
                    offset: Offset(0, 2), // changes position of shadow
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3.0),
                child: Text(
                  "${productData.proTax.toStringAsFixed(1)} %",
                  style: AppTextStyles.poppinsRegular.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }

  BlocBuilder<WishlistCubit, WishlistState> buildAddFavoriteIcon() {
    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        WishlistCubit wishListController = WishlistCubit.get(context);
        if(AppLocalStorage.token != null){
          if(  productData.userId.toString()==CacheHelper.getData(key: 'UserId').toString()){
            return const SizedBox.shrink();
          }
        }
        return InkWell(
          onTap: () {
            if (AppLocalStorage.token == null) {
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
                                    borderSide: const BorderSide(color: AppColor.black),
                                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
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
            } else {
              wishListController.toggleWishAction(product: productData);
            }
          },
          child: ProductStar(isSelect: wishListController.wishListContain(productId: productData.id ?? -1)),
        );
      },
    );
  }

  Widget buildEditIcon() {
    return InkWell(
      onTap: () {
        onEdit!();
      },
      child: SizedBox(
        height: 30.h,
        width: 30.h,
        child: Card(
          shadowColor: AppColor.white,
          elevation: 2.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: AppColor.white,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset('assets/images/svg/edit.svg'),
          ),
        ),
      ),
    );
  }
}
