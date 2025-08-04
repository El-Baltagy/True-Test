import 'package:easy_localization/easy_localization.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/notifications/notifcations.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/notifications.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/chat_list/chat_list.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/product_details_screen/product_details_screen_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/saved_search/saved_seach.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/common_widgets/appbar_search_row.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../modules/app_layout/views/app_layout.dart';
import '../user_products_screen/user_products_screen.dart';

class NotificationViewModel {
  final Function() _refresh;

  NotificationViewModel(this._refresh);

  // ============= vars ==========
  final RefreshController _refreshController = RefreshController(initialRefresh: false);
  final NotificationsRepo _repo = NotificationsImp();
  bool _isBodyLoading = false;
  static NotificationResponse? notifyResponse;

  // ============= init ==========
  void init() async {
    // if (notifyResponse == null)
      _callApiFirstTime();
  }



// ============= data ==========
  bool get isBodyBusy => _isBodyLoading;

  RefreshController get refreshController => _refreshController;

  List<NotificationOne> get notifications => (notifyResponse?.data ?? []);

  // ============= onChange ==========

  // ============= taps ==========
  void onTapItem(NotificationOne item, context) async {

    if (item.getIsTypeMsg() && item.isRead != 1) {
      if ( item.isRead != 1 && item.id != null) _updateIsRead(item.id!);
      navigateTo(widget: const ChatList());
    }

    if (item.getIsTypeRenew() && item.isRead != 1) {
      bool isClick = await showNotification(context, item.productId??-1, item.prodcut?.name ?? '');
      if (isClick && item.isRead != 1 && item.id != null) _updateIsRead(item.id!);
    }
    if (item.getIsTypeFilter()) {
      navigateTo(widget: const SavedSearch());
      if (item.isRead != 1 && item.id != null) _updateIsRead(item.id!);
      return;
    }
    if (item.getIsTypeNew()) {
      navigateTo(widget:  ProductDetailsScreenV2(productId: item.productId.toString()));
      if (item.isRead != 1 && item.id != null) _updateIsRead(item.id!);
      return;
    }
    if (item.subscribeId!=null  ) {
      if ( item.isRead != 1 && item.id != null) _updateIsRead(item.id!);
      navigateTo(widget: UserProductsScreen(productId: item.subscribeId.toString()));
    }
  }

  void onRefresh() async {
    await _getAllNotify(page: 1, onLoad: false);
    _refreshController.refreshCompleted();
  }

  bool isLastPage() {
    final int currentPage = notifyResponse?.meta?.currentPage ?? 0;
    final int lastPage = notifyResponse?.meta?.lastPage ?? 0;
    return currentPage >= lastPage;
  }
  void onLoading() async {
    final int currentPage = notifyResponse?.meta?.currentPage ?? 0;
    final int lastPage = notifyResponse?.meta?.lastPage ?? 0;
    if (currentPage <= lastPage) {
      await _getAllNotify(page: currentPage + 1, onLoad: true);
    } else {
      // await Future.delayed(const Duration(milliseconds: 500));
      // ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
    }
    _refreshController.loadComplete();
  }

// ============= privet ==========
  void _setBodyBusy(bool busy) {
    _isBodyLoading = busy;
    _refresh();
  }

  void _callApiFirstTime() async {
    _setBodyBusy(true);
    await _getAllNotify(page: 1, onLoad: false);
    _setBodyBusy(false);
  }

  Future _getAllNotify({int page = 1, bool onLoad = true}) async {
    notifyResponse==null;
    (await _repo.getAllNotify(page)).fold(
      (l) => l.showToast(),
      (r) {
        if (!onLoad) notifyResponse = r;
        if (onLoad) notifyResponse?.data?.addAll(r.data ?? []);
        notifyResponse?.meta = r.meta;
        _refresh();
      },
    );
  }

  void _updateIsRead(int id) async {
    (await _repo.unRead(id)).fold(
      (l) => l.showToast(),
      (r) {
        notifyResponse?.data?.singleWhere((e) => e.id == id).isRead = 1;
        AppBarSearchRow.notificationsCount -=1;
        _refresh();
      },
    );
  }
}