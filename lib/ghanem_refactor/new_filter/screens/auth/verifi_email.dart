import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

class VerifyEmailSuccessView extends StatelessWidget {
  const VerifyEmailSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if(didPop) return;
        onTapLogin();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: InkWell(onTap: onTapLogin, child: const SizedBox(height: 50, width: 50, child: Icon(Icons.arrow_back_ios, color: Colors.black))),
          title: Text(LocaleKeys.verifyAccount.tr()),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [

              const SizedBox(height: 50),
              buildLoginImageItem(),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(LocaleKeys.welComeShop.tr(), style: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500)),
                  const SizedBox(width: 2),
                  const Text(CloneSettings.appNameEn, style: TextStyle(color: AppColor.primary, fontSize: 20, fontWeight: FontWeight.w500)),
                  const SizedBox(width: 2),
                  const Text("!", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 10),
              Text(LocaleKeys.checkYourMail.tr(), textAlign: TextAlign.center, style: const TextStyle(color: Colors.black, fontSize: 18)),
              const SizedBox(height: 50),
              const Spacer(),
              CustomButton(
                buttonText: LocaleKeys.login.tr(),
                height: 48.h,
                fontSize: Dimensions.fontSizeLarge,
                onPressed: onTapLogin,
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLoginImageItem() => SizedBox(
        // width: 150,
        height: 100,
        child: Image.asset("assets/images/logo.jpeg"),
      );

  void onTapLogin() {
    navigateReplaceTo(widget: const LoginScreen());
  }
}
