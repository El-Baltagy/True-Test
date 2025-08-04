import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_model/shared_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/app_version_repo.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/build_version_dialog.dart';

part 'get_version_state.dart';

class GetVersionCubit extends Cubit<GetVersionState> {
  GetVersionCubit() : super(GetVersionInitial());
  String? version = '';

  final AppVersionRepo _repo = AppVersionRepoImp();

  Future<void> getMobileVersion(BuildContext context, {String? type}) async {
    emit(GetVersionLoading());

    final res = await _repo.getAppVersion(type: type);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(GetVersionFailure());
      },
      (r) {
        version = r.data;
        print(version);
        if (Platform.isAndroid) {
          if (int.parse(version.toString()) >= int.parse(AppConstants.version.toString())) {
            Future.delayed(Duration.zero, () {
              showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) {
                    return const BuildVersionDialogWidget();
                  });
            });
          }
        } else {
          if (int.parse(version.toString()) >= int.parse(AppConstants.versionIos.toString())) {
            Future.delayed(Duration.zero, () {
              showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) {
                    return const BuildVersionDialogWidget();
                  });
            });
          }
        }
        emit(GetVersionSuccess());
      },
    );
  }
}
