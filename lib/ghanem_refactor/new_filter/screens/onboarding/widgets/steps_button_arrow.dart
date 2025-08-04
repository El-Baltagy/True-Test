import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/utils/dimensions.dart';

import '../page_view_item.dart';

class StepsContainer extends StatelessWidget {
  const StepsContainer({
    super.key,
    required this.page,
    required List<PageViewModel> list,
    required PageController controller,
  })  : _list = list,
        _controller = controller;

  final int page;
  final List<PageViewModel> _list;
  final PageController _controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (page < _list.length && page != _list.length - 1) {
          _controller.animateToPage(page + 1, duration: const Duration(microseconds: 500), curve: Curves.easeInCirc);
        } else {
          await AppLocalStorage.saveValue(AppConstants.onBoardingSeen, true);
          if(context.mounted)Navigator.of(context).pushNamed(AppConstants.appLayout);
        }
      },
      child: CircleAvatar(
        minRadius: Dimensions.radiusExtraExtraLarge,
        backgroundColor: const Color(0xFF455A64),
        child: Icon(
          Icons.keyboard_arrow_right,
          color: Colors.white,
          size: 35.0.sp,
        ),
      ),
    );
  }
}
