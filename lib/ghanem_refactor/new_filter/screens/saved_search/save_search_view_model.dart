import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/saved_search/save_history.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/saved_search_repo.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/add_edit_filter/views/filter_result_screen/filter_result_screen.dart';
import 'package:shop/modules/add_edit_filter/views/filter_result_screen/filter_result_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';

class SaveSearchViewModel {
  final Function() _refresh;

  SaveSearchViewModel(this._refresh);

// ============== init ==============
  final SavedSearchRepo _repo = SavedSearchImp();
  static SavedHistory? _savedHistory;

  bool _isBodyLoading = false;
  bool _isBodyUpdate = false;
  final Map<String, bool> _busyMap = {};

  void init() async {
    if (_savedHistory == null) _setBodyBusy(true);
    if (_savedHistory != null) _setBodyUpdate(true);
    (await _repo.getHistory()).fold(
      (l) => ToastManager.handelFailure(l),
      (r) => _savedHistory = r,
    );
    _isBodyUpdate = false;
    _setBodyBusy(false);
  }

  // ============== data ==============
  List<SavedSearchOne> get listSaved => _savedHistory?.data?.where((e) => !e.isHide).toList() ?? [];


  bool get isBodyBusy => _isBodyLoading;
  bool get isBodyUpdate => _isBodyUpdate;

  String get title => LocaleKeys.savedSearch.tr();

  // ============== taps ==============

  void onTapSearch(SavedSearchOne item, context) {
    navigateTo(context: context, widget: FilterResultScreen(savedSearchMode: SavedSearchMode(item, item.category?.name)));
  }

  void onTapDeleteSearch(int? id) async {
    String key = "d$id";
    if ((_busyMap[key] ?? false) || id == null) return;
    _setBusyByName(key, true);
    _hideByID(id, true);
    (await _repo.deleteFilter(id)).fold(
      (l) {
        ToastManager.handelFailure(l);
        _hideByID(id, false);
      },
      (r) => _removeById(id),
    );
    _setBusyByName(key, false);
  }

  onTapFav(int? id) async {
    String key = "f$id"; // unique key of fav icon of this element
    if ((_busyMap[key] ?? false) || id == null) return; // if this id is freeze don't do any thing
    _setBusyByName(key, true); // freeze the fav icon of this id
    int oldStatus = listSaved.firstWhere((e) => e.id == id).activeNotify ?? 0; // get current status
    int newStatus = oldStatus == 0 ? 1 : 0; // revers current status
    _upDateFavStatus(id, newStatus); // update ui before call api
    (await _repo.toggleNotify(id: id, status: newStatus)).fold(
      (l) {
        ToastManager.handelFailure(l); // if not ok show toast
        _upDateFavStatus(id, oldStatus); // then return old status
      },
      (r) => null, // if ok don't do any thing
    );
    _setBusyByName(key, false); // release the fav icon of this id
  }

  // ============== privet ==============

  // when you delete object you need to remove it and update the screen
  void _removeById(int? id) {
    _savedHistory?.data?.removeWhere((e) => e.id == id);
    _refresh();
  }

  void _hideByID(int? id, bool isHide) {
    _savedHistory?.data?.singleWhere((e) => e.id == id).isHide = isHide;
    _refresh();
  }

  // when you change FAV status you need to update it and update the screen
  void _upDateFavStatus(int? id, int newStatus) {
    _savedHistory?.data?.singleWhere((e) => e.id == id).activeNotify = newStatus;
    _refresh();
  }

  void _setBodyBusy(bool busy) {
    _isBodyLoading = busy;
    _refresh();
  }
void _setBodyUpdate(bool busy) {
    _isBodyUpdate = busy;
    _refresh();
  }

  void _setBusyByName(String name, bool busy) {
    _busyMap[name] = busy;
    _refresh();
  }
}
