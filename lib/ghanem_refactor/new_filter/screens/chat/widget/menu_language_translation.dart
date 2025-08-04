import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';

class MenuLanguageTranslation extends StatefulWidget {
  final void Function(String)? onChangedLanguage;
  // final bool isLoadingLanguage;

  const MenuLanguageTranslation(
      {super.key, required this.onChangedLanguage});

  @override
  State<MenuLanguageTranslation> createState() => _MenuLanguageTranslationState();
}

class _MenuLanguageTranslationState extends State<MenuLanguageTranslation> {
  List<LanguageModel>? languagesList;

  void getLanguages() {
    languagesList = [
      LanguageModel(id: 1, languageCode: 'ar', languageTitle: "العربية"),
      LanguageModel(id: 2, languageCode: 'en', languageTitle: "English"),
      LanguageModel(id: 3, languageCode: 'ru', languageTitle: "Русский"),
      LanguageModel(id: 4, languageCode: 'de', languageTitle: "Deutsch"),
      LanguageModel(id: 5, languageCode: 'tr', languageTitle: "Türkçe"),
      LanguageModel(id: 6, languageCode: 'el', languageTitle: "Greek"),
      // LanguageModel(id: 7, languageCode: 'sq', languageTitle: "Albanian"),
    ];
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getLanguages();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    content: SizedBox(
    width: width * 31,
    height: 340.h,
    child: Padding(
    padding: EdgeInsets.only(top: 15.h),
    child: Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: AppColor.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ...languagesList!.map((e) => oneButton(e,() {
            print('e.languageCode e.languageCode ${e.languageCode}');
            widget.onChangedLanguage!(e.languageCode ?? "");
            setState(() {});
          },)),
        ],
      ),
    ),)));
  }

  Widget oneButton(LanguageModel languageModel, [Function()? onTap]) => GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            ),
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 45.h,
              decoration: BoxDecoration(color: AppColor.primary,
                  borderRadius: BorderRadius.circular(10)),
              child: Center(
                child:
                // widget.isLoadingLanguage == true ?
                // const CircularProgressIndicator(color: AppColor.white,) :
                Text(
                  languageModel.languageTitle ?? "",
                  style: const TextStyle(fontWeight: FontWeight.w600,color: AppColor.white),
                ),
              ),
            ),
          ),
        ),
      );
}

class LanguageModel {
  int? id;
  String? languageCode;
  String? languageTitle;

  LanguageModel({this.id, this.languageCode, this.languageTitle});
}
