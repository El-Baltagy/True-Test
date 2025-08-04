import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/notifications/notifcations.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/notification_screen/notify_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shared_states/empty_wishlist_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

class NotificationScreenV2 extends StatefulWidget {
  const NotificationScreenV2({super.key});

  @override
  State<NotificationScreenV2> createState() => _NotificationScreenV2State();
}

class _NotificationScreenV2State extends State<NotificationScreenV2> {
  void _reFresh() {
    if (mounted) setState(() {});
  }

  late final NotificationViewModel _model = NotificationViewModel(_reFresh);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  late final width = context.width;
  late final height = context.height;

  @override
  Widget build(BuildContext context) {
    return AppBodyTemplateWidget(
      title: LocaleKeys.notification.tr(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: child(),
      ),
    );
  }

  Widget child() {
    print("_model.notifications.isEmpty : ${_model.notifications.isEmpty} , _model.isBodyBusy : ${_model.isBodyBusy}");
    if (_model.isBodyBusy) return loadingShimmer();
    if (_model.notifications.isEmpty) return const EmptyListWidget(type: EmptyListType.notifications);
    return body();
  }

  Widget loadingShimmer() => ListView.separated(
        itemCount: 19,
        itemBuilder: (_, __) => ShimmerHelper().buildBasicShimmer(height: 160),
        separatorBuilder: (_, __) => const SizedBox(height: 20),
      );

  SmartRefresher body() {
    return SmartRefresher(
      controller: _model.refreshController,
      onLoading: _model.onLoading,
      onRefresh: _model.onRefresh,
      enablePullDown: true,
      physics: ScrollPhysics(),
      enablePullUp: _model.isLastPage(),
      footer: UTI.customFooter2(isLastPage: _model.isLastPage),
      child: ListView.separated(
        physics: ScrollPhysics(),
        itemBuilder: (_, i) => oneNotify(_model.notifications[i]),
        separatorBuilder: (_, __) => const SizedBox(height: 20),
        itemCount: _model.notifications.length,
        // itemCount: 10,
      ),
    );
  }

  Widget oneNotify(NotificationOne item) {
    final bool isRead = item.isRead == 1;
    const double heightCard = 100;
    // return SizedBox();
    return InkWell(
      onTap: () => _model.onTapItem(item, context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        elevation: isRead ? 0 : 3.0,
        color: isRead ? Colors.grey.shade200 : AppColor.white,
        shadowColor: AppColor.white,
        child: Container(
          height: heightCard,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            // color: randomColor,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Row(
            children: [
              UTI.cachedImage(item.getFirstImgUrl(), width: 50, height: heightCard / 2, radius: 5),
              const SizedBox(width: 10),
              Expanded(
                flex: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(item.title ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(item.details ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text("🕥 ${(item.createdAt ?? '')}", maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              Expanded(flex: 10, child: Icon(Icons.arrow_forward_ios, color: isRead ? Colors.grey : AppColor.primary)),
            ],
          ),
        ),
      ),
    );
  }
}
