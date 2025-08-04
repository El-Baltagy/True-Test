import 'package:shop/aaa_clone/clone_settengs.dart';

class ApiConstantsV2 {
  // static const String baseUrl = 'http://shop-crm.germaniatek.net/api/';
  static const String baseUrl = CloneSettings.baseUrl;
  // static const String baseUrl2 = CloneSettings.baseUrl2;

  // =============== pagination ================
  static const paginationQuery = "page";

  // =============== auth ================
  static const deleteAccount = "users/delete";
  static const userInfo = "users/user_info";
  static const updateUserInfo = "users/update_profile";

  // =============== home ================
  static const addProductUrl = "products";
  static const deleteProduct = "products/delete";
  static const detailsProductUrl = "products";
  static const recommendedProducts = "recomendation_products";

  // =============== notifications ================
  static const notifications = "users/all/notifications";
  static const unreadNotifications = "users/update/notifications";
  static const notificationsCount = "users/unread/notifications/count";

  // =============== add ================
  static const addProduct = "products";
  static const mobileVersion = "users/get/mobile_version";
  static const editProduct = "update-product-request";

  // =============== filter ================
  static const filter = "product/filter";

  // =============== saved search ================
  static const addSearch = "search/filter/store";

  static String enableNotify(int id) => "search/filter/toggle_notify/$id";

  static String deleteFilter(int id) => "/save/filter/$id";
  static const searchHistory = "search/filter/history";

  // =============== chat ================
  static const String sendMsgChat = "messages";

  static String deleteMsg(int id) => "messages/$id";
  static const String getAllChats = "user/chats";
  static const String oneChat = "user/all/chats";
  static const String translateTextChat = "message/translate";

  // =============== stories ================
  // static String historyStories() => "user/stories/history";
  static String historyStories =  "user/stories/history";
  static String recommendedStories = "product_story";
  static String viewStory(id) => "story/view/$id";

  // =============== shops ================
  static const allShops = "all/shops";

  static String shopDetails(int id) => "shop/details/$id";

  // =============== other ================
  static const categories = "categories";

  // =============== packages ================
  static const allPackages = "categories";
  static const packagePayment = "coin_packages";
  static const finishGooglePay = "/my/coins/callback";
  static const paymentReference = "/coins/add/payment/reference";

  ///////////////////////////////////////////////////////////////////
  static const myProductUrl = "user/products";

  static String userSub(String id) => "users/user_subscribtion/$id";
  static String productRecommended5(int id) => "product/recommendedProducts/$id";
  static const searchUser = "product/search";
  static const reNewProduct = "product/renew";


  static String subCategories(String id) => "categories/$id/subcats";

  static String states(String id) => "country/states/$id";

  static String brands(String id) => "categories/$id/brands";
  static String subBrands(String id) => "brand/$id/sub_brands";

  static String options(String id) => "categories/$id/options";

  //  =============== notification ================


  //  =============== Auth ================
  static const usersDelete = " users/delete";

// =============== ? ================
// =============== ? ================
// =============== ? ================
}
