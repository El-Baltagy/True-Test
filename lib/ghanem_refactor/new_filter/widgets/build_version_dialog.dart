
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/build_text.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:store_redirect/store_redirect.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';


class BuildVersionDialogWidget extends StatelessWidget {
  const BuildVersionDialogWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return  PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
      },
      child: Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0)
        ),
        child: SizedBox(
          height:  AppConstants.size(context).height * .38,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppConstants.size(context).width * .05,vertical: AppConstants.size(context).height * .02),
            child: SizedBox(
              child: NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (overscroll) {
                  overscroll.disallowIndicator();
                  return true;
                },
                child: SizedBox(
                    height: AppConstants.size(context).height * .38,
                  child: Column(
                    children:  [
                      SizedBox(height: AppConstants.size(context).height * .02),

                      SvgPicture.asset("assets/images/svg/update_app.svg"),
                      SizedBox(height: AppConstants.size(context).height * .02),
                       BuildTextWidget(
                        txt:  LocaleKeys.weHaveANewVersionOfTheApplicationPleaseClickOnUpdate.tr(),
                        fontSize: AppConstants.size(context).width * .035,
                         center: true,
                      ),
                      SizedBox(height: AppConstants.size(context).height * .02),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          StoreRedirect.redirect(
                            androidAppId: "com.germaniatek.kktc",
                            iOSAppId: "6450666646",
                          );

                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(vertical: AppConstants.size(context).height * .015,),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppConstants.mainButtonColor),
                          child: BuildTextWidget(
                            color: AppConstants.mainColor,
                            txt: LocaleKeys.update.tr(),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  Future<void> _launchUrl(String appId) async {
    final url = Uri.parse(
      Platform.isAndroid
          ? "market://details?id=$appId"
          : "https://apps.apple.com/app/id$appId",
    );
    launchUrl(
      url,
     // mode: LaunchMode.externalApplication,
    );
  }
}