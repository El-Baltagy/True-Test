
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/modules/packages/view/package_view_model.dart';
import 'package:shop/modules/packages/view/widget/package_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/utils/app_palette.dart';
import '../../../ghanem_refactor/new_filter/widgets/widget_custom.dart';
import '../../app_layout/views/app_layout.dart';
import '../../payment/widget/payment_packages_view_model.dart';

class PackageScreen extends StatefulWidget {
  const PackageScreen({Key? key}) : super(key: key);

  @override
  State<PackageScreen> createState() => _PackageScreenState();
}

class _PackageScreenState extends State<PackageScreen> {





  void _refresh() {
    if (mounted) setState(() {});
  }

  late final PackagesViewModelViewModel packagesViewModelViewModel = PackagesViewModelViewModel(_refresh);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // packageViewModel.getAllPackage();
    packagesViewModelViewModel.init();
  }

  void onTapBack(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const AppLayout()), (route) => false);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: SafeArea(
        child:  CustomAppBar(
          onTap: () => onTapBack(context),
          title: LocaleKeys.registerPackage.tr(),
          widgetCustom: Padding(
            padding: EdgeInsets.only(top: 15.h),
            child: packageListWidget(),
          ),
        ),
      ),
    );
  }
  Widget packageListWidget() {
    if (packagesViewModelViewModel.isBodyLoaded) return const Center(child: CircularProgressIndicator());
    return ListView.builder(
      shrinkWrap: true,
      itemCount: packagesViewModelViewModel.packages.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 3.h),
          child: PackageWidget(
            allPackageResponsePayment: packagesViewModelViewModel.packages[index],
            onTapBuyPackage: (){
              packagesViewModelViewModel.onTapPay(packagesViewModelViewModel.packages[index]);
            },
          ),
        );
      },);
  }



}

