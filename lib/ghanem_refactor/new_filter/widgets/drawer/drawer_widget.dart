import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/drawer/drawr_view_model.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../modules/puplic/widgets/ticker_widget.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final DrawerViewModel _model = DrawerViewModel(_refresh);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      child: Column(children: [
        Expanded(flex: 130, child: profile()),
        Expanded(flex: 700, child: options()),
      ]),
    );
  }

  Widget profile() => InkWell(
        onTap: _model.onTapProfile,

        child: Container(
          decoration: BoxDecoration(color: AppColor.primary, borderRadius: borderRadius()),
          child: Padding(
            padding:   const EdgeInsets.symmetric(horizontal: 16).copyWith(
              top: 22,
              bottom: 8
            ),
            child: Row(children: [

              // if (_model.userImg == null) const CircleAvatar(backgroundImage: AssetImage('assets/images/logo.jpeg'), radius: 30),
             UTI.profileImage(_model.userImg),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 140, child: Text(_model.userName, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600))),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(width: 140, child: Text(_model.userInfo, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 14))),
                ],
              ),
              const Spacer(),
              iconGo(),
            ]),
          ),
        ),
      );

  BorderRadius borderRadius() {
    bool left = Localizations.localeOf(context).languageCode == "ar";
    if (left) return const BorderRadius.only(bottomLeft: Radius.circular(16));
    return const BorderRadius.only(bottomRight: Radius.circular(16));
  }

  BorderRadius borderRadiusBottom() {
    bool left = Localizations.localeOf(context).languageCode == "ar";
    if (left) return const BorderRadius.only(topLeft: Radius.circular(16));
    return const BorderRadius.only(topRight: Radius.circular(16));
  }

  Widget options() => Container(
        decoration: BoxDecoration(color: AppColor.white, borderRadius: borderRadiusBottom()),
        child: Padding(
          padding:   const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 20),
          child: ListView.builder(
              itemCount: _model.listSettings.length,
              itemBuilder: (_, i) => Padding(
                    padding:   EdgeInsets.only(top: i==0?0:12),
                    child: oneSetting(_model.listSettings[i]),
                  )),
        ),
      );

  Widget oneSetting(SettingInfo info) => InkWell(
        onTap: info.onTap,
        child: Row(
          children: [
            Icon(info.icon, color: AppColor.primary, size: 20),
            const SizedBox(width: 12),
            // Expanded(child: Text(info.name,style: TextStyle(fontSize: 16.sp),maxLines: 1,overflow: TextOverflow.ellipsis,)),
            Expanded(
              child: TickerWidget(
                txt: info.name ?? "",
                fontSize: 16.sp,
                textStyle: const TextStyle(fontSize: 18,),
              ),
            ),
            // const Spacer(),
            const SizedBox(width: 5),
            iconGo(),
          ],
        ),
      );

  Widget iconGo([double height = 48.0]) => Container(
        height: height,
        width: height,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: AppColor.lightPrimary),
        child: const Icon(Icons.arrow_forward_ios),
      );
}
