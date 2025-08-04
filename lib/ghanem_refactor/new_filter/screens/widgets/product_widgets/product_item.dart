import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_state.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_star.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

class ProductItem extends StatelessWidget {
  final ProductModel product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => ProductDetailsScreenV2(
            // product: product,
            productId: product.id.toString(),
          ),
        ));
      },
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
                    child: product.photoList.isEmpty
                        ? UTI.noImageProduct()
                        : CachedNetworkImage(
                            fit: BoxFit.cover,
                            height: 135.h,
                            width: MediaQuery.of(context).size.width,
                            imageUrl: product.photoList[0],
                            placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppColor.primary)),
                            errorWidget: (context, url, error) =>  UTI.noImageProduct(),
                          ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildDiscountWidget(context),
                      buildAddFavoriteIcon(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          5.heightBox,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    product.name??'',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.poppinsMedium.copyWith(color: AppColor.lightBlack, fontWeight: FontWeight.w500),
                  ),
                ),
                buildPrice(),
              ],
            ),
          ),
          Text(
            product.description??"",
            style: AppTextStyles.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  SizedBox buildDiscountWidget(BuildContext context) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (product.oldPrice != null && product.proTax != 0.0)
            Container(
              padding: const EdgeInsets.all(3.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3.r),
                color: product.proTax != 0.0 ? AppColor.discountColor : null,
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
                  "${product.proTax.toStringAsFixed(1)} %",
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

  Text buildPrice() {
    return Text(
      "${product.price??0} ${CloneSettings.currencyPriceEn}",
      // style: AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600, fontSize: Dimensions.fontSizeSemiSmall),
      style: TextStyle(color: CloneSettings.priceColor, fontFamily: Fonts.poppins, fontWeight: FontWeight.w400, fontSize: Dimensions.fontSizeLarge),
    );
  }

  BlocBuilder<WishlistCubit, WishlistState> buildAddFavoriteIcon() {
    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        WishlistCubit wishListController = WishlistCubit.get(context);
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
                                shape: OutlineInputBorder(borderSide: const BorderSide(color: AppColor.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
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
              wishListController.toggleWishAction(product: product);
            }
          },
          child: ProductStar(isSelect: wishListController.wishListContain(productId: product.id??-1)),
        );
      },
    );
  }
}
