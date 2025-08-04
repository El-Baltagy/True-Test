import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_favorite_user_cubit/my_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/build_custom_radio.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/build_text.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_custom.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

class CurrencyChangeScreen extends StatefulWidget {
  static int selectedCurrency = -1;

  static String get getCurrentCurrencyCode {
    return locals.where((e) => e.id == selectedCurrency).firstOrNull?.code ?? locals.first.code;
  }

  static List<CurrencyInfo> get locals => [
        // CurrencyInfo(id: 1, code: 'ar', title: LocaleKeys.arabic.tr()),
        // CurrencyInfo(id: 1, code: 'RUB', title: "Ruble", symbol: "₽"), // russian ruble
        CurrencyInfo(id: 2, code: 'EUR', title: "Euro", symbol: "€"), // german Euro
        CurrencyInfo(id: 3, code: 'TRY', title: "Turkish Lira", symbol: "₺"), // Turkish Lira
        CurrencyInfo(id: 4, code: 'USD', title: "USD", symbol: "\$"), // USD
        CurrencyInfo(id: 5, code: 'GBP', title: "GBP", symbol: "£"), // USD
      ];

  const CurrencyChangeScreen({super.key});

  @override
  State<CurrencyChangeScreen> createState() => CurrencyChangeScreenState();
}

class CurrencyChangeScreenState extends State<CurrencyChangeScreen> {
  @override
  void initState() {
    super.initState();
    if (CacheHelper.getData(key: "langValue") == null) {
      CacheHelper.saveData(key: "langValue", value: 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return  PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        onTapBack(context);
      },
      child: Scaffold(
        backgroundColor: AppColor.primary,
        body: CustomAppBar(
          title: LocaleKeys.currency.tr(),
          onTap: () => onTapBack(context),
          widgetCustom: Container(
            margin: EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: Column(
              children: [
                Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Lottie.asset("assets/lottie/currency.json", fit: BoxFit.scaleDown),
                    )),
                ...CurrencyChangeScreen.locals.map((e) => oneLang(e)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget oneLang(CurrencyInfo info) {
    return InkWell(
      onTap: () async {
        onChangess(info.id, info);
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10),
        decoration: BoxDecoration(
            color: info.id == CurrencyChangeScreen.selectedCurrency ? AppColor.primary : Colors.white,
            borderRadius: BorderRadius.circular(MediaQuery.of(context).size.width * .02),
            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.3), spreadRadius: 1, blurRadius: 1, offset: const Offset(0, 1))]),
        child: Row(
          children: [
            CustomRadio(
              groupValue: CurrencyChangeScreen.selectedCurrency,
              value: info.id,
              onChanged: (int i) async {
                onChangess(i, info);
              },
            ),
            const SizedBox(width: 20),
            BuildTextWidget(
              txt: info.title,
              fontSize: MediaQuery.of(context).size.width * .038,
              fontWeight: FontWeight.w600,
              color: info.id == CurrencyChangeScreen.selectedCurrency ? Colors.white : Colors.grey.shade700,
              // fontWeight: FontWeight.w600,
            ),
            const Spacer(),
            BuildTextWidget(
              txt: "( ${info.symbol} )",
              fontSize: MediaQuery.of(context).size.width * .038,
              fontWeight: FontWeight.w700,
              color: Colors.indigo,
              // fontWeight: FontWeight.w600,
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }

  void onChangess(int i, CurrencyInfo info) {
    print("inddddddeeeeexxxx $i");
    // CacheHelper.saveData(key: "langValue", value: i);
    // appCubit.changeValueLanguage(i);
    // await context.setLocale(Locale(info.code));
    CacheHelper().setCurrency(info.id);
    CurrencyChangeScreen.selectedCurrency = info.id;
    // ProductDataCache.clearCache();
    MyProductV2Cubit.get(navigatorKey.currentContext!).clearProductAfterLogout();
    MyFavoriteUserCubit.get(navigatorKey.currentContext!).clearFavoriteUsers(); // todo مش شغالة
    WishlistCubit.get(navigatorKey.currentContext!).clearData();
    HomeCubit.get(navigatorKey.currentContext!).cleatRecommendedProduct();

    if (mounted) onTapBack(context);
  }

  void onTapBack(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const AppLayout()), (route) => false);
  }
}

class CurrencyInfo {
  String code;

  int id;
  String symbol;
  String title;

  CurrencyInfo({required this.code, required this.symbol, required this.id, required this.title});

  @override
  bool operator ==(Object other) => identical(this, other) || other is CurrencyInfo && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
