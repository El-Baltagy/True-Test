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
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/pay_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_star.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/translations/locale_keys.g.dart';



class ProductStoryListItemCard extends StatefulWidget {
  final double width;
  final AllStoryVideoResponseModel? allStoryVideoResponseModel;
  final Function()? onDelete, onEdit,onTap;

  const ProductStoryListItemCard({
    super.key,
    required this.width,
    required this.allStoryVideoResponseModel,
    this.onDelete,
    this.onEdit,
    this.onTap,
  });

  @override
  State<ProductStoryListItemCard> createState() => _ProductStoryListItemCardState();
}

class _ProductStoryListItemCardState extends State<ProductStoryListItemCard> {
  String? lottie;

  @override
  Widget build(BuildContext context) {
    // var dateList = widget.productData.createdDate?.split(' ');
    var date = widget.allStoryVideoResponseModel?.product?.createdDate;
    return InkWell(
      onTap: () {
        print("widget.productId 2");
        print(widget.allStoryVideoResponseModel?.product?.id);
        widget.onTap != null
            ? widget.onTap!()
            : Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => ProductDetailsScreenV2(
            productId: widget.allStoryVideoResponseModel?.product?.id.toString())));
      },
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
                        child: widget.allStoryVideoResponseModel?.product.photoList.isEmpty == true
                            ? UTI.noImageProduct()
                            : CachedNetworkImage(
                          fit: BoxFit.cover,
                          height: 175.h,
                          width: MediaQuery.of(context).size.width,
                          imageUrl: widget.allStoryVideoResponseModel?.product.photoList.first ?? "",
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
                            if (widget.allStoryVideoResponseModel!.product!.proTax > 0)
                              Container(
                                margin: const EdgeInsets.all(3.0),
                                padding: const EdgeInsets.all(1.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.r),
                                  color: widget.allStoryVideoResponseModel!.product!.proTax > 0.0 ? AppColor.discountColor : null,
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
                                    "${widget.allStoryVideoResponseModel?.product?.proTax.toStringAsFixed(1)} %",
                                    style: AppTextStyles.poppinsRegular.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              )
                          ],
                        ),
                      ),
                    ),
                  ],
                )),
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
                          widget.allStoryVideoResponseModel?.product?.name ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.poppinsMedium.copyWith(color: AppColor.lightBlack, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                  3.heightBox,
                  // Spacer(),
                  Text(
                    widget.allStoryVideoResponseModel?.product?.description ?? '',
                    style: AppTextStyles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  3.heightBox,
                  buildPrice(),
                  5.heightBox,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.allStoryVideoResponseModel?.product?.location ?? "",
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
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPrice() {
    if (widget.allStoryVideoResponseModel?.product?.productPriceType == "zv") {
      return Text(
        LocaleKeys.gift.tr(),
        style: AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600),
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "${widget.allStoryVideoResponseModel?.product?.price} ${CloneSettings.currencyPriceEn}",
          // style: AppTextStyles.poppinsRegular.copyWith(fontWeight: FontWeight.w600),
          style:
          TextStyle(color: CloneSettings.priceColor, fontFamily: Fonts.poppins, fontWeight: FontWeight.w600, fontSize: Dimensions.fontSizeLarge),
        ),
        10.widthBox,
        if ((widget.allStoryVideoResponseModel?.product?.oldPrice ?? 0) > (widget.allStoryVideoResponseModel?.product?.price ?? 0))
          Expanded(
            child: Text(
              "${widget.allStoryVideoResponseModel?.product?.oldPrice} ${CloneSettings.currencyPriceEn}",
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

}

