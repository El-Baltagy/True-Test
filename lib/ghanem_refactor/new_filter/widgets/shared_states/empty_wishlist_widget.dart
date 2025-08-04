import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/utils/styles.dart';

enum EmptyListType { usersFav, productFav, notifications, productDeleted, story }

class EmptyListWidget extends StatelessWidget {
  final EmptyListType type;

  const EmptyListWidget({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: height,
      width: width,
      child: Column(
        children: [
          Container(
            constraints: BoxConstraints(minHeight: height * 0.4, maxHeight: height * 0.6),
            child: SvgPicture.asset(type.getImagePath, fit: BoxFit.contain, height: MediaQuery.of(context).size.height * .3),
          ),
          AutoSizeText(
            "\n${type.getTitle}",
            style: AppTextStyles.poppinsRegular.copyWith(
              color: AppColor.lightBlack,
              fontFamily: Fonts.poppins,
              fontWeight: FontWeight.w400,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

extension EmptyListTypeEx on EmptyListType {
  String get getTitle => switch (this) {
        EmptyListType.productFav => LocaleKeys.emptyWishList.tr(),
        EmptyListType.usersFav => LocaleKeys.emptyUserFav.tr(),
        EmptyListType.notifications => LocaleKeys.noNotifications.tr(),
        EmptyListType.productDeleted => LocaleKeys.thisProductDeleted.tr(),
        EmptyListType.story => LocaleKeys.noStories.tr(),
      };

  String get getImagePath => switch (this) {
        EmptyListType.productFav => "assets/images/svg/add_to_cart.svg",
        EmptyListType.usersFav => 'assets/images/svg/no_user.svg',
        EmptyListType.notifications => 'assets/images/svg/no_notifications.svg',
        EmptyListType.productDeleted => 'assets/images/svg/Cancelled event-pana.svg',
        EmptyListType.story => 'assets/images/svg/no_user.svg',
      };
}
