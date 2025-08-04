import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
import 'package:shop/modules/app_layout/cubit/app_layout_cubit/app_layout_cubit.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/build_custom_radio.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_custom.dart';
 import '../ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import '../ghanem_refactor/new_filter/screens/video_player_story/data/cubit/story_cubit/story_cubit.dart';
import '../ghanem_refactor/new_filter/screens/widgets/build_text.dart';
import '../modules/auth/business_logic/auth_cubit/auth_cubit.dart';

class LanguagesScreen extends StatefulWidget {
  const LanguagesScreen({super.key});

  @override
  State<LanguagesScreen> createState() => _LanguagesScreenState();
}

class _LanguagesScreenState extends State<LanguagesScreen> {
  List<LangInfo> get _locals =>
      [
        // LangInfo(id: 1, code: 'ar', title: LocaleKeys.arabic.tr()),
        LangInfo(id: 1, code: 'ar', title: LocaleKeys.arabicLanguage.tr()),
        LangInfo(id: 2, code: 'en', title: LocaleKeys.englishLanguage.tr()),
        LangInfo(id: 3, code: 'ru', title: LocaleKeys.russianLanguage.tr()),
        LangInfo(id: 4, code: 'de', title:LocaleKeys.germanLanguage.tr()),
        LangInfo(id: 5, code: 'tr', title: LocaleKeys.turkishLanguage.tr()),
        LangInfo(id: 6, code: 'el', title: LocaleKeys.greekLanguage.tr()),
        LangInfo(id: 7, code: 'sq', title: LocaleKeys.albanianLanguage.tr()),
      ];
  late final AppLayoutCubit appCubit = BlocProvider.of<AppLayoutCubit>(context);
  // @override
  // void initState() {
  //   super.initState();
     // if (CacheHelper.getData(key: "langValue") == null) {
    //   CacheHelper.saveData(key: "langValue", value: 2);
      // CacheHelper.saveData(key: "langValue", value: _locals.indexWhere((e) => e.code==AppLocalStorage.language));
     // }
  // }



  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (v) async {
        if(v) return;
        onTapBack(context);
      },
      child: Scaffold(
        backgroundColor: AppColor.primary,
        body: CustomAppBar(
          title: LocaleKeys.languages.tr(),
          onTap: () => onTapBack(context),
          widgetCustom: Container(
            margin: EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: BlocBuilder<AppLayoutCubit, AppLayoutState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Expanded(flex: 2, child: Lottie.asset("assets/lottie/lang.json", fit: BoxFit.scaleDown)),
                    ..._locals.map((e) => oneLang(e)),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }


  Widget oneLang(LangInfo lang) {
    return InkWell(
      onTap: () async{
         await onChangeIndex(lang.id, lang).whenComplete(() => MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true));

      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10),
        decoration: BoxDecoration(
          color: appCubit.selectedLanguage == lang.id ? AppColor.primary : Colors.white,
          borderRadius: BorderRadius.circular(MediaQuery
              .of(context)
              .size
              .width * .02),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.3), spreadRadius: 1, blurRadius: 1, offset: const Offset(0, 1))],
        ),
        child: Row(
          children: [
            CustomRadio(
              groupValue: appCubit.selectedLanguage,
              value: lang.id,
              onChanged: (int i) async {
                await onChangeIndex(i, lang);
              },
            ),
            const SizedBox(width: 20),
            BuildTextWidget(
              txt: lang.title,
              fontSize: MediaQuery
                  .of(context)
                  .size
                  .width * .038,
              fontWeight: FontWeight.w600,
              color: appCubit.selectedLanguage == lang.id ? Colors.white : Colors.grey.shade700,
              // fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> onChangeIndex(int i, LangInfo lang) async {
    if (kDebugMode) {
      print("inddddddeeeeexxxx $i");
      print("inddddddeeeeexxxx ${lang.title}");
      print("inddddddeeeeexxxx ${lang.code}");
      print("inddddddeeeeexxxx ${lang.id}");
    }
    StoryCubit.get(context).myProductWithoutStoryResponseListModel = null;
    CacheHelper.saveData(key: "langValue", value: i);
    appCubit.changeValueLanguage(i);
    AuthCubit.get(context).notificationLanguage(languageLanguage: lang.code ?? "");
    await context.setLocale(Locale(lang.code));
    CacheHelper().setLanguage(lang.code);

    ProductDataCache.clearCache();
    if (mounted) onTapBack(context);
  }

  void onTapBack(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const AppLayout()), (route) => false);
  }
}

class LangInfo {
  String code;
  int id;
  String title;

  LangInfo({required this.code, required this.id, required this.title});
}
