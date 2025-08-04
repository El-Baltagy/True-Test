import 'package:shop/aaa_clone/clone_settengs.dart';

class ApiConstants {
  static const String baseUrl = CloneSettings.baseUrl;
  // static const String baseUrl = 'http://shop-crm.germaniatek.net/api';

  static const registerUrl = "/users/register";
  static const verifyUrl = "/users/verify";
  static const loginUrl = "/users/login";
  static const profileUser = "/users/user_info";
  static const slider = "/banners";
  static const contactUsUser = "/users/contact_us";
  static const resendVerifyCode = "/users/resend-verify-code";
  static const updateProfileUser = "/users/update_profile";
  static const addAdsProduct = "/banners/store";
  static const forgotPasswordUrl = "/users/forgot-password";
  static const confirmPasswordOTPUrl = "/users/verify-token";
  static const resetPasswordUrl = "/users/reset-password";
  static const categoriesUrl = "/categories";
  static const addProductUrl = "/products";
  static const myProductUrl = "/user/products";
  static const updateProduct = "/update-product-request";
  static const deleteImageProduct = "/delete";
  static const updateImageProduct = "/upload-image";
  static const renewProduct = "/product/renew";
  static const modelVehicles = "/brand-attributes";
  ///.......
  static const filters = "/product/filter";
  static const getLocation = "/get/lat/lng";
  static const options = "/options";
  static const governorates = "/country";
  static const allGovernorates = "/countries/all";
  static const changePassword = "/users/change_password";
  static const notification = "/users/all/notifications";
  static const notificationLanguage = "users/update/language";
  static const myFavoriteUser = "/users";
  static const subscribersUser = "me/subscribers";
  static const subscribeUser = "subscribe";
  static const unsubscribeUser = "unsubscribe";
  static const updateFCMTokenUri = "/users/fcm_token_update";
  static const cities = "/cities";
  static const areas = "/areas";
  static const userFavoritesUrl = "/user/favorites";
  static const addProductToFavoriteUrl = "/add/product/favorites";
  static const removeProductFromFavoriteUrl = "/remove/product/favorites";
  static const coinPackages = "/coin_packages";
  static const paymentReference = "/coins/add/payment/reference";
  static const isPaymentFinishedSuccess = "/my/coins/callback";

// =============== stories ================
  static String historyStories(String deviceToken) =>  "user/stories/history/$deviceToken";
  static String allProductNoStory = "all/products/with_no_stories";
  static String recommendedStories = "product_story";
  static String deleteStories(id) => "product_story/$id";
  static String viewStory(id) => "story/view/$id";
  static String likeStory(id) => "story/like/$id";


}
