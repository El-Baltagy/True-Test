import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/utils/dialog_widget.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_state.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/pay_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_star.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/helpers/cache_helper.dart';
import '../../../../app/utils/components.dart';

enum ProductScreenType { myProduct, normal, filter }

class ProductListItemCard extends StatefulWidget {
  final double width;
  final ProductScreenType type;
  final ProductModel productData;
  final Function()? onDelete, onEdit,onTap;

  const ProductListItemCard({
    super.key,
    required this.width,
    required this.productData,
    this.type = ProductScreenType.normal,
    this.onDelete,
    this.onEdit,
    this.onTap,
  });

  @override
  State<ProductListItemCard> createState() => _ProductListItemCardState();
}

class _ProductListItemCardState extends State<ProductListItemCard> {
  String? lottie;

  @override
  Widget build(BuildContext context) {
    // var dateList = widget.productData.createdDate?.split(' ');
    var date = widget.productData.createdDate;
    return InkWell(
      onTap: () {
        if (widget.onTap != null) {
          widget.onTap!();
        }  else{
          if (widget.productData.expire==1) {
            showNotification(context, widget.productData.id??-1, widget.productData .name ?? '');
          }  else{
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProductDetailsScreenV2(productId: widget.productData.id.toString())));

          }
        } },
      child: Container(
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
        child: Row(
          children: [
            // image
            Expanded(
                flex: 3,
                child: Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    SizedBox(
                      height: 127.h,
                      width: MediaQuery.of(context).size.width,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        child: widget.productData.photoList.isEmpty
                            ? UTI.noImageProduct()
                            : CachedNetworkImage(
                                fit: BoxFit.cover,
                                height: 175.h,
                                width: MediaQuery.of(context).size.width,
                                imageUrl: widget.productData.photoList.first,
                                placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppColor.primary)),
                                errorWidget: (context, url, error) => UTI.noImageProduct(),
                              ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (widget.productData.proTax > 0)
                              Container(
                                margin: const EdgeInsets.all(3.0),
                                padding: const EdgeInsets.all(1.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.r),
                                  color: widget.productData.proTax > 0.0 ? AppColor.discountColor : null,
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
                                    "${widget.productData.proTax.toStringAsFixed(1)} %",
                                    style: AppTextStyles.poppinsRegular.copyWith(
                                      color: Colors.white))))])))])),
            3.widthBox,
            Expanded(
              flex: 6,
              child: Container(
                // color: Colors.green,
                padding: EdgeInsets.all(Dimensions.paddingSize),
                margin: EdgeInsets.only(
                    top: Dimensions.paddingSizeExtraSmall,
                    bottom: 0,
                    left: Dimensions.paddingSizeExtraSmall,
                    right: Dimensions.paddingSizeExtraSmall),
                child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.productData.name ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.poppinsMedium.copyWith(color: AppColor.lightBlack, fontWeight: FontWeight.w500))),
                      if (widget.type == ProductScreenType.normal) buildAddFavoriteIcon(),
                      if (widget.type == ProductScreenType.myProduct)
                        ...[
                          buildEditIcon(),
                          // if(widget.productData.is_active==0)
                          // ...[
                          //   10.horizontalSpace,
                          //   PayWidget(packageId:widget.productData.package_id?? 0,
                          //     productID:widget.productData.id.toString() ,
                          //   ),
                          // ]

                        ],

                    ],
                  ),
                  3.heightBox,
                  // Spacer(),
                  if(widget.productData.description?.isNotEmpty == true)
                  Text(
                    widget.productData.description ?? '',
                    style: AppTextStyles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  3.heightBox,
                  // Spacer(),

                  buildPrice(),
                  5.heightBox,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.productData.location ?? "",
                          style: AppTextStyles.caption,
                          maxLines: 1,
                        ),
                      ),
                      Text(
                        date ?? '',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                  // if(widget.type==ProductScreenType.myProduct)
                  //
                  // DeleteAndEditButtonMyProduct(onDelete:  widget.onDelete,onEdit: widget.onEdit),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPrice() {
    if (widget.productData.productPriceType == "zv") {
      return Text(
        LocaleKeys.gift.tr(),
        style: AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600),
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "${widget.productData.price} ${CloneSettings.currencyPriceEn}",
          // style: AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600),
          style:
              TextStyle(color: CloneSettings.priceColor, fontFamily: Fonts.poppins, fontWeight: FontWeight.w600, fontSize: Dimensions.fontSizeLarge),
        ),
        10.widthBox,
        if ((widget.productData.oldPrice ?? 0) > (widget.productData.price ?? 0))
          Expanded(
            child: Text(
              "${widget.productData.oldPrice} ${CloneSettings.currencyPriceEn}",
              style: TextStyle(
                  color: AppColor.lightBlack,
                  fontFamily: Fonts.poppins,
                  fontWeight: FontWeight.w400,
                  overflow: TextOverflow.ellipsis,
                  fontSize: Dimensions.fontSizeSemiSmall,
                  textBaseline: TextBaseline.ideographic,
                  decoration: TextDecoration.lineThrough),
            ),
          ),
      ],
    );
  }

  Widget buildEditIcon() {
    return InkWell(
      onTap: () {
        widget.onEdit!();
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


  BlocBuilder<WishlistCubit, WishlistState> buildAddFavoriteIcon() {
    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        WishlistCubit wishListController = WishlistCubit.get(context);
        if(AppLocalStorage.token != null){
          if( widget.productData.userId.toString()==CacheHelper.getData(key: 'UserId').toString()){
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
                                  // addProductCubit.deleteProductItem(context,productId: productData.id.toString(),isSold: '0');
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
                                  //  addProductCubit.deleteProductItem(context,productId: productData.id.toString(),isSold: '1');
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
                          animationBuilder: lottie != null
                              ? LottieBuilder.asset(
                                  lottie.toString(),
                                )
                              : null,
                          customView: Dialogs.holder,
                          color: Colors.white,
                        ),
                      ));
            } else {
              wishListController.toggleWishAction(product: widget.productData);
            }
          },
          child: ProductStar(isSelect: wishListController.wishListContain(productId: widget.productData.id ?? -1)),
        );
      },
    );
  }
}

