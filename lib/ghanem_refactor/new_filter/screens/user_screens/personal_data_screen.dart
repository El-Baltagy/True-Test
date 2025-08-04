// import 'dart:io';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:material_dialogs/material_dialogs.dart';
// import 'package:material_dialogs/widgets/buttons/icon_button.dart';
// import 'package:shop/app/utils/LoadingWidget.dart';
// import 'package:shop/ghanem_refactor/business_logic/profile_cubit/profile_cubit.dart';
// import 'package:shop/ghanem_refactor/business_logic/update_profile_cubit/update_profile_cubit.dart';
// import 'package:shop/modules/app_layout/views/app_layout.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
// import 'package:shop/app/utils/dialog_widget.dart';
// import 'package:shop/translations/locale_keys.g.dart';
// import 'package:shop/modules/puplic/widgets/custom_button.dart';
// import 'package:shop/ghanem_refactor/new_filter/widgets/widget_custom.dart';
// import 'package:shop/app/utils/app_constants_proxy.dart';
// import 'package:shop/app/utils/app_palette.dart';
// import 'package:shop/app/utils/app_size_boxes.dart';
// import 'package:shop/app/utils/dimensions.dart';
// import 'package:shop/app/utils/styles.dart';
// import 'package:easy_localization/easy_localization.dart';
// import '../auth/change_password_screen.dart';
//
// class PersonalDataScreen extends StatefulWidget {
//   const PersonalDataScreen({super.key});
//
//   @override
//   State<PersonalDataScreen> createState() => _PersonalDataScreenState();
// }
//
// class _PersonalDataScreenState extends State<PersonalDataScreen> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//   }
//
//   File? imageFile;
//
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     BlocProvider.of<ProfileCubit>(context, listen: false).getUserProfile();
//     loadData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const AppLayout()));
//         return false;
//       },
//       child: Scaffold(
//         key: _scaffoldKey,
//         backgroundColor: AppPalette.primary,
//         body: CustomAppBar(
//           onTap: () {
//             Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const AppLayout()));
//           },
//           title: LocaleKeys.profile.tr(),
//           widgetCustom: BlocConsumer<ProfileCubit, ProfileState>(
//             listener: (BuildContext context, ProfileState state) async {
//               //  _handleLoginListener(context, state);
//             },
//             builder: (BuildContext context, ProfileState state) {
//               ProfileCubit profileCubit = ProfileCubit.get(context);
//               if (state is ErrorProfileState) {
//                 return const LoadingWidget(data: '');
//               } else if (state is SuccessProfileState) {
//                 String profileImageUser = '${state.userDataModel?.user?.userImagePath}/${state.userDataModel?.user?.photo}';
//
//                 return SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       25.heightBox,
//                       BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
//                         builder: (context, stateUpdateProfile) {
//                           UpdateProfileCubit updateProfileCubit = UpdateProfileCubit.get(context);
//                           return Column(
//                             children: [
//                               state.userDataModel?.user?.photo != null
//                                   ? Center(
//                                       child: Stack(
//                                         children: [
//                                           imageFile != null
//                                               ? GestureDetector(
//                                                   onTap: () async {
//                                                     showDialog(
//                                                         context: _scaffoldKey.currentContext!,
//                                                         builder: (context) => Dialog(
//                                                               backgroundColor: Colors.white,
//                                                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                               alignment: Alignment.bottomCenter,
//                                                               insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
//                                                               child: CustomDialogWidget(
//                                                                 msgStyle: const TextStyle(height: 2),
//                                                                 // title: LocaleKeys.chosePhotoWith.tr(),
//                                                                 titleStyle: const TextStyle(
//                                                                   color: Colors.blueGrey,
//                                                                   overflow: TextOverflow.ellipsis,
//                                                                 ),
//                                                                 actions: [
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.gallery.tr(),
//                                                                       // color: Colors.transparent,
//                                                                       shape: OutlineInputBorder(
//                                                                           borderSide: const BorderSide(color: AppPalette.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       textStyle: const TextStyle(color: Colors.black),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                     ),
//                                                                   ),
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.camera);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.camera.tr(),
//                                                                       // iconData: Icons.done,
//                                                                       color: AppPalette.primary,
//                                                                       textStyle: const TextStyle(color: Colors.white),
//                                                                       shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                       // iconColor: Colors.white,
//                                                                     ),
//                                                                   ),
//                                                                 ],
//                                                                 customView: Dialogs.holder,
//                                                                 color: Colors.white,
//                                                               ),
//                                                             ));
//                                                   },
//                                                   child: ClipOval(
//                                                     child: Image.file(
//                                                       imageFile!,
//                                                       width: 95.w,
//                                                       height: 95.h,
//                                                       fit: BoxFit.cover,
//                                                     ),
//                                                   ),
//                                                 )
//                                               : GestureDetector(
//                                                   onTap: () async {
//                                                     showDialog(
//                                                         context: _scaffoldKey.currentContext!,
//                                                         builder: (context) => Dialog(
//                                                               backgroundColor: Colors.white,
//                                                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                               alignment: Alignment.bottomCenter,
//                                                               insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
//                                                               child: CustomDialogWidget(
//                                                                 msgStyle: const TextStyle(height: 2),
//                                                                 //  title: LocaleKeys.chosePhotoWith.tr(),
//                                                                 titleStyle: const TextStyle(
//                                                                   color: Colors.blueGrey,
//                                                                   overflow: TextOverflow.ellipsis,
//                                                                 ),
//                                                                 actions: [
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.gallery.tr(),
//                                                                       // color: Colors.transparent,
//                                                                       shape: OutlineInputBorder(
//                                                                           borderSide: const BorderSide(color: AppPalette.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       textStyle: const TextStyle(color: Colors.black),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                     ),
//                                                                   ),
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.camera);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.camera.tr(),
//                                                                       // iconData: Icons.done,
//                                                                       color: AppPalette.primary,
//                                                                       textStyle: const TextStyle(color: Colors.white),
//                                                                       shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                       // iconColor: Colors.white,
//                                                                     ),
//                                                                   ),
//                                                                 ],
//
//                                                                 customView: Dialogs.holder,
//                                                                 color: Colors.white,
//                                                               ),
//                                                             ));
//                                                   },
//                                                   child: ClipOval(
//                                                     child: CachedNetworkImage(
//                                                       fit: BoxFit.cover,
//                                                       width: 95.w,
//                                                       height: 95.h,
//                                                       imageUrl: profileImageUser,
//                                                       placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: AppPalette.primary)),
//                                                       errorWidget: (context, url, error) =>  UTI.noImageProduct(),
//                                                     ),
//                                                   ),
//                                                 ),
//                                           Positioned(
//                                             bottom: MediaQuery.of(context).size.height * 0.024 * .1,
//                                             right: MediaQuery.of(context).size.height * 0.024 * .2,
//                                             child: GestureDetector(
//                                               onTap: () async {
//                                                 showDialog(
//                                                     context: _scaffoldKey.currentContext!,
//                                                     builder: (context) => Dialog(
//                                                           backgroundColor: Colors.white,
//                                                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                           alignment: Alignment.bottomCenter,
//                                                           insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
//                                                           child: CustomDialogWidget(
//                                                             msgStyle: const TextStyle(height: 2),
//                                                             //   title: LocaleKeys.chosePhotoWith.tr(),
//                                                             titleStyle: const TextStyle(
//                                                               color: Colors.blueGrey,
//                                                               overflow: TextOverflow.ellipsis,
//                                                             ),
//                                                             actions: [
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                 child: IconsButton(
//                                                                   onPressed: () async {
//                                                                     try {
//                                                                       final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//                                                                       if (image == null) return;
//                                                                       final iamgeTempoary = File(image.path);
//                                                                       setState(() => imageFile = iamgeTempoary);
//                                                                       // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                       updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text, profileCubit.lastNameController.text,
//                                                                           profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                     } on PlatformException catch (e) {
//                                                                       if (kDebugMode) {
//                                                                         print(e);
//                                                                       }
//                                                                     }
//                                                                     Navigator.pop(context);
//                                                                   },
//                                                                   text: LocaleKeys.gallery.tr(),
//                                                                   // color: Colors.transparent,
//                                                                   shape: OutlineInputBorder(
//                                                                       borderSide: const BorderSide(color: AppPalette.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                   textStyle: const TextStyle(color: Colors.black),
//                                                                   padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                 ),
//                                                               ),
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                 child: IconsButton(
//                                                                   onPressed: () async {
//                                                                     try {
//                                                                       final image = await ImagePicker().pickImage(source: ImageSource.camera);
//                                                                       if (image == null) return;
//                                                                       final iamgeTempoary = File(image.path);
//                                                                       setState(() => imageFile = iamgeTempoary);
//                                                                       // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                       updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text, profileCubit.lastNameController.text,
//                                                                           profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                     } on PlatformException catch (e) {
//                                                                       if (kDebugMode) {
//                                                                         print(e);
//                                                                       }
//                                                                     }
//                                                                     Navigator.pop(context);
//                                                                   },
//                                                                   text: LocaleKeys.camera.tr(),
//                                                                   // iconData: Icons.done,
//                                                                   color: AppPalette.primary,
//                                                                   textStyle: const TextStyle(color: Colors.white),
//                                                                   shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                   padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                   // iconColor: Colors.white,
//                                                                 ),
//                                                               ),
//                                                             ],
//
//                                                             customView: Dialogs.holder,
//                                                             color: Colors.white,
//                                                           ),
//                                                         ));
//                                               },
//                                               child: Container(
//                                                 width: 25,
//                                                 height: 25,
//                                                 decoration: BoxDecoration(color: AppPalette.primary, borderRadius: BorderRadius.circular(10)),
//                                                 child: const Icon(
//                                                   Icons.edit,
//                                                   color: AppPalette.white,
//                                                   size: 18,
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     )
//                                   : Center(
//                                       child: Column(
//                                         children: [
//                                           imageFile != null
//                                               ? GestureDetector(
//                                                   onTap: () async {
//                                                     showDialog(
//                                                         context: _scaffoldKey.currentContext!,
//                                                         builder: (context) => Dialog(
//                                                               backgroundColor: Colors.white,
//                                                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                               alignment: Alignment.bottomCenter,
//                                                               insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
//                                                               child: CustomDialogWidget(
//                                                                 msgStyle: const TextStyle(height: 2),
//                                                                 //   title: LocaleKeys.chosePhotoWith.tr(),
//                                                                 titleStyle: const TextStyle(
//                                                                   color: Colors.blueGrey,
//                                                                   overflow: TextOverflow.ellipsis,
//                                                                 ),
//                                                                 actions: [
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.gallery.tr(),
//                                                                       // color: Colors.transparent,
//                                                                       shape: OutlineInputBorder(
//                                                                           borderSide: const BorderSide(color: AppPalette.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       textStyle: const TextStyle(color: Colors.black),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                     ),
//                                                                   ),
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.camera);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.camera.tr(),
//                                                                       // iconData: Icons.done,
//                                                                       color: AppPalette.primary,
//                                                                       textStyle: const TextStyle(color: Colors.white),
//                                                                       shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                       // iconColor: Colors.white,
//                                                                     ),
//                                                                   ),
//                                                                 ],
//
//                                                                 customView: Dialogs.holder,
//                                                                 color: Colors.white,
//                                                               ),
//                                                             ));
//                                                   },
//                                                   child: ClipOval(
//                                                     child: Image.file(
//                                                       imageFile!,
//                                                       width: 95.w,
//                                                       height: 95.h,
//                                                       fit: BoxFit.cover,
//                                                     ),
//                                                   ),
//                                                 )
//                                               : GestureDetector(
//                                                   onTap: () async {
//                                                     showDialog(
//                                                         context: _scaffoldKey.currentContext!,
//                                                         builder: (context) => Dialog(
//                                                               backgroundColor: Colors.white,
//                                                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                               alignment: Alignment.bottomCenter,
//                                                               insetPadding: EdgeInsets.symmetric(vertical: Dimensions.paddingSize, horizontal: Dimensions.paddingSize),
//                                                               child: CustomDialogWidget(
//                                                                 msgStyle: const TextStyle(height: 2),
//                                                                 //   title: LocaleKeys.chosePhotoWith.tr(),
//                                                                 titleStyle: const TextStyle(
//                                                                   color: Colors.blueGrey,
//                                                                   overflow: TextOverflow.ellipsis,
//                                                                 ),
//                                                                 actions: [
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.gallery.tr(),
//                                                                       // color: Colors.transparent,
//                                                                       shape: OutlineInputBorder(
//                                                                           borderSide: const BorderSide(color: AppPalette.black), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       textStyle: const TextStyle(color: Colors.black),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                     ),
//                                                                   ),
//                                                                   Padding(
//                                                                     padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSmall),
//                                                                     child: IconsButton(
//                                                                       onPressed: () async {
//                                                                         try {
//                                                                           final image = await ImagePicker().pickImage(source: ImageSource.camera);
//                                                                           if (image == null) return;
//                                                                           final iamgeTempoary = File(image.path);
//                                                                           setState(() => imageFile = iamgeTempoary);
//                                                                           // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                                           updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text,
//                                                                               profileCubit.lastNameController.text, profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                                         } on PlatformException catch (e) {
//                                                                           if (kDebugMode) {
//                                                                             print(e);
//                                                                           }
//                                                                         }
//                                                                         Navigator.pop(context);
//                                                                       },
//                                                                       text: LocaleKeys.camera.tr(),
//                                                                       // iconData: Icons.done,
//                                                                       color: AppPalette.primary,
//                                                                       textStyle: const TextStyle(color: Colors.white),
//                                                                       shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
//                                                                       padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall, vertical: Dimensions.paddingSizeDefault),
//                                                                       // iconColor: Colors.white,
//                                                                     ),
//                                                                   ),
//                                                                 ],
//
//                                                                 customView: Dialogs.holder,
//                                                                 color: Colors.white,
//                                                               ),
//                                                             ));
//                                                   },
//                                                   child: SizedBox(
//                                                       width: 95.w,
//                                                       height: 95.h,
//                                                       child: Container(
//                                                         decoration: BoxDecoration(
//                                                             shape: BoxShape.circle,
//                                                             image: DecorationImage(
//                                                               image: CachedNetworkImageProvider(profileImage),
//                                                               fit: BoxFit.cover,
//                                                             )),
//                                                       )),
//                                                 ),
//                                           Positioned(
//                                             bottom: MediaQuery.of(context).size.height * 0.024 * .1,
//                                             right: MediaQuery.of(context).size.height * 0.024 * .2,
//                                             child: GestureDetector(
//                                               onTap: () async {
//                                                 try {
//                                                   final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//                                                   if (image == null) return;
//                                                   final iamgeTempoary = File(image.path);
//                                                   setState(() => imageFile = iamgeTempoary);
//                                                   // addProductCubit.updateImageProduct(context, stateProductDetails.showDetailsProductResponseModel![0].id.toString(), image1!);
//                                                   updateProfileCubit.updateProfileImageUser(context, profileCubit.firstNameController.text, profileCubit.lastNameController.text,
//                                                       profileCubit.emailController.text, profileCubit.mobileController.text, imageFile!);
//                                                 } on PlatformException catch (e) {
//                                                   if (kDebugMode) {
//                                                     print(e);
//                                                   }
//                                                 }
//                                               },
//                                               child: Container(
//                                                 width: 25,
//                                                 height: 25,
//                                                 decoration: BoxDecoration(color: AppPalette.primary, borderRadius: BorderRadius.circular(10)),
//                                                 child: const Icon(
//                                                   Icons.edit,
//                                                   color: AppPalette.white,
//                                                   size: 18,
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                               10.heightBox,
//                               updateProfileCubit.updateIsPhotoLoading ? UTI.loading() : Container(),
//                               5.heightBox,
//                             ],
//                           );
//                         },
//                       ),
//                       33.heightBox,
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
//                         child: Form(
//                           key: _formKey,
//                           child: Column(
//                             children: [
//                               InputTextFormField(
//                                 hintText: LocaleKeys.firstName.tr(),
//                                 textEditingController: profileCubit.firstNameController,
//                                 validator: (val) {
//                                   if (val.isEmpty) {
//                                     return LocaleKeys.enter_your_name.tr();
//                                   } else {
//                                     return null;
//                                   }
//                                 },
//                                 // focusNode: _firstNameFocus,
//                                 // nextFocusNode: _lastNameFocus,
//                                 textInputType: TextInputType.name,
//                                 inputAction: TextInputAction.next,
//                               ),
//                               12.heightBox,
//                               InputTextFormField(
//                                 hintText: LocaleKeys.lastName.tr(),
//                                 textEditingController: profileCubit.lastNameController,
//                                 validator: (val) {
//                                   if (val.isEmpty) {
//                                     return LocaleKeys.enter_your_name.tr();
//                                   } else {
//                                     return null;
//                                   }
//                                 },
//                                 // focusNode: _lastNameFocus,
//                                 // nextFocusNode: _mobileFocus,
//                                 textInputType: TextInputType.name,
//                                 inputAction: TextInputAction.next,
//                               ),
//                               12.heightBox,
//                               InputTextFormField(
//                                 hintText: LocaleKeys.mobileNumber.tr(),
//                                 textEditingController: profileCubit.mobileController,
//                                 validator: (val) {
//                                   if (val.length < 8) {
//                                     return LocaleKeys.enter_a_valid_phone.tr();
//                                   } else {
//                                     return null;
//                                   }
//                                 },
//                                 // focusNode: _mobileFocus,
//                                 // nextFocusNode: _emailFocus,
//                                 textInputType: TextInputType.phone,
//                                 inputAction: TextInputAction.next,
//                               ),
//                               12.heightBox,
//                               InputTextFormField(
//                                 hintText: LocaleKeys.email.tr(),
//                                 textEditingController: profileCubit.emailController,
//                                 validator: (val) {
//                                   if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(val)) {
//                                     return LocaleKeys.enter_a_valid_email.tr().toString();
//                                   } else {
//                                     return null;
//                                   }
//                                 },
//                                 // focusNode: _emailFocus,
//                                 // nextFocusNode: _passwordFocus,
//                                 textInputType: TextInputType.emailAddress,
//                                 inputAction: TextInputAction.next,
//                               ),
//                               12.heightBox,
//                               InputTextFormField(
//                                 hintText: '*******',
//                                 readOnly: true,
//                                 textEditingController: profileCubit.passwordController,
//                                 validator: (val) {
//                                   // if (val.length < 6) {
//                                   //   return LocaleKeys.password_is_too_short.tr();
//                                   // } else {
//                                   //   return null;
//                                   // }
//                                 },
//                                 //focusNode: _passwordFocus,
//                                 textInputType: TextInputType.visiblePassword,
//                                 secure: profileCubit.showPassword,
//                                 suffixIcon: InkWell(
//                                     onTap: profileCubit.togglePassword,
//                                     child: Icon(
//                                       profileCubit.showPassword ? Icons.visibility_off : Icons.visibility,
//                                       color: AppPalette.black,
//                                     )),
//                                 // showPassword: profileCubit.togglePassword,
//                                 inputAction: TextInputAction.done,
//                               ),
//                               12.heightBox,
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ChangePasswordScreen()));
//                                 },
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       "${LocaleKeys.changePassword.tr()} ${Localizations.localeOf(context).languageCode == "en" ? "?" : "؟"}",
//                                       style: AppTextStyles.poppinsRegular,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               25.heightBox,
//                               BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
//                                 builder: (context, state) {
//                                   UpdateProfileCubit updateProfileCubit = UpdateProfileCubit.get(context);
//                                   return Column(
//                                     children: [
//                                       state is updateProfileLoadingState
//                                           ? UTI.loading()
//                                           : Padding(
//                                               padding: EdgeInsets.symmetric(horizontal: 35.h),
//                                               child: CustomButton(
//                                                 width: double.infinity,
//                                                 buttonText: LocaleKeys.save.tr(),
//                                                 onPressed: () => updateProfileUser(updateProfileCubit, profileCubit),
//                                                 height: 48.h,
//                                                 fontSize: Dimensions.fontSizeLarge,
//                                               ),
//                                             ),
//                                     ],
//                                   );
//                                 },
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       15.heightBox,
//                     ],
//                   ),
//                 );
//               }
//               return const LoadingWidget(data: '');
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   void updateProfileUser(UpdateProfileCubit cubit, ProfileCubit profileCubit) {
//     if (_formKey.currentState!.validate()) {
//       cubit.updateProfileUser(
//           context: context,
//           firstName: profileCubit.firstNameController.text,
//           lastName: profileCubit.lastNameController.text,
//           email: profileCubit.emailController.text,
//           phoneNumber: profileCubit.mobileController.text);
//     }
//   }
//
//   loadData() {
//     BlocProvider.of<ProfileCubit>(context, listen: false).getUserProfile();
//   }
// }
