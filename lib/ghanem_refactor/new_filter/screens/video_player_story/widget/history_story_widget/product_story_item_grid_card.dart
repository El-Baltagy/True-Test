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

import '../../../../../../app/helpers/cache_helper.dart';


class ProductStoryGridItemCard extends StatelessWidget {
  final double width;
  final AllStoryVideoResponseModel? allStoryVideoResponseModel; // todo replace this
  final Function()? onTap;

  const ProductStoryGridItemCard(
      {super.key, required this.width, this.allStoryVideoResponseModel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: InkWell(
        onTap: () {

          (onTap != null)
              ? onTap!()
              : Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
              ProductDetailsScreenV2(productId: allStoryVideoResponseModel?.product?.id.toString())));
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
                      child: allStoryVideoResponseModel?.product?.photoList.isEmpty == true
                          ? UTI.noImageProduct()
                          : CachedNetworkImage(
                        fit: BoxFit.cover,
                        height: 135.h,
                        width: MediaQuery.of(context).size.width,
                        imageUrl: allStoryVideoResponseModel?.product?.photoList[0] ?? "",
                        placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppColor.primary)),
                        errorWidget: (context, url, error) => UTI.noImageProduct(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: buildDiscountWidget(context),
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
                      allStoryVideoResponseModel?.product?.name??'',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.poppinsMedium.copyWith(color: AppColor.lightBlack, fontWeight: FontWeight.w500),
                    ),
                  ),
                  buildPrice(),
                ],
              ),
            ),
            SizedBox(
              height: 31,
              child: Text(
                allStoryVideoResponseModel?.product?.description ?? "",
                style: AppTextStyles.caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // if (type == ProductScreenType.myProduct)
            //   DeleteAndEditButtonMyProduct(
            //     onDelete: onDelete,
            //     onEdit: onEdit,
            //   ),
          ],
        ),
      ),
    );
  }



  Text buildPrice() {
    String price = "${allStoryVideoResponseModel?.product?.price} ${CloneSettings.currencyPriceEn}";
    if (allStoryVideoResponseModel?.product?.productPriceType == "zv") price = LocaleKeys.gift.tr();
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
          if (allStoryVideoResponseModel?.product?.oldPrice != null && allStoryVideoResponseModel!.product!.proTax > 0.0)
            Container(
              padding: const EdgeInsets.all(3.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3.r),
                color: allStoryVideoResponseModel!.product!.proTax > 0.0 ? AppColor.discountColor : null,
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
                  "${allStoryVideoResponseModel?.product?.proTax.toStringAsFixed(1)} %",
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


}
