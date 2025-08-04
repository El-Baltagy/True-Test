import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/data/models/response_user_model.dart';
import 'package:shop/data/repositories/auth_repo.dart';
import 'package:shop/data/webservices/api_services/auth_services.dart';
import 'package:shop/data/webservices/api_services/change_password_service.dart';
import 'package:shop/data/webservices/api_services/profile_user_serive.dart';
import 'package:shop/ghanem_refactor/business_logic/my_favorite_user_cubit/my_favorite_user_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/wishlist_cubit/wishlist_cubit.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial()) {
    // getUserProfile();
  }

  static ProfileCubit get(BuildContext context) => BlocProvider.of(context);

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  int index = 0;

  bool isLoading = false;
  bool updateIsLoading = false;
  bool showPassword = true;
  bool showNewPassword = true;
  bool showOldPassword = true;
  LoginModel? loginModel;

  getUserProfile() {
    isLoading = true;
    emit(LoadingProfileState());
    ProfileUserService.checkProfileDetails().then((value) {
      if (value?.success == true) {
        isLoading = false;
        loginModel = value!;
        // print('image url');
        // print('${value.user?.userImagePath}/${value.user?..photo}');
        // CustomFlutterToast(value?.user?.userName);
        emit(SuccessProfileState(value));
        firstNameController.text = '${loginModel?.user?.firstName}';

        lastNameController.text = '${loginModel?.user?.lastName}';

        emailController.text = '${loginModel?.user?.email}';

        mobileController.text = '${loginModel?.user?.phoneNumber}';
      } else {
        isLoading = false;
        //  CustomFlutterToast(value?.message);
      }
    }).catchError((onError) {
      isLoading = false;
      emit(ErrorProfileState(error: ''));
    });
  }

  Future<bool> changePassword(BuildContext context, String newPassword, String oldPassword) async {
    emit(updateChangePasswordLoadingState());
    try {
      var value = await ChangePasswordService.changePassword(newPassword, oldPassword);
      if (value?.success == true) {
        emit(ChangePasswordSuccessProfileState(value?.message));
        print('password update success');
        return true;
      } else {
        print('password update error');
        emit(updateChangePasswordErrorState());
      }
    } catch (e, s) {
      emit(updateChangePasswordErrorState());
      print(s);
    }
    return false;
  }

  togglePassword() {
    showPassword = !showPassword;
    //  emit(ChangeIconOldPasswordState());
    print('showPassword ssss');
  }

  toggleNewPassword() {
    showNewPassword = !showNewPassword;
    emit(ChangeIconNewPasswordState());
    print('showPassword ssss');
  }

  toggleOldPassword() {
    showOldPassword = !showOldPassword;
    emit(ChangeIconOldPasswordState());
    print('showPassword ssss');
  }

  changeIndex(int index) {
    this.index = index;
    // emit(ChangeIndexState());
  }

  void logout() async {
    emit(AuthenticationLoading());
    AuthServices.updateFcmToken(null);

    await AuthRepo().deleteUser();

    CacheHelper.removeData(key: 'fcmToken');
    MyProductV2Cubit.get(navigatorKey.currentContext!).clearProductAfterLogout();
    MyFavoriteUserCubit.get(navigatorKey.currentContext!).clearFavoriteUsers(); // todo مش شغالة
    WishlistCubit.get(navigatorKey.currentContext!).clearData();
    emit(AuthenticationStateUnauthenticated());
  }
}
