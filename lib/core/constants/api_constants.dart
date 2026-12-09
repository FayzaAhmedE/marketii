abstract final class ApiConstants {
  static const String baseUrl = 'https://supermarket-dan1.onrender.com/api/v1';

  static const String loginEndpoint = "/auth/signIn";
  static const String signUpEndpoint = "/auth/signUp";
  static const String resetPassCodeEndpoint = "/auth/resetPassCode";
  static const String activeResetPassEndpoint = "/auth/activeResetPass";
  static const String resetPasswordEndpoint = "/auth/resetPassword";

  static const String profileUserDataEndpoint = "/portfoilo/userData";
  static const String profileEditUserDataEndpoint = "/portfoilo/editUserData";

  static const String getProductsEndpoint = "/home/products?skip=0&limit=10";
  static const String getAllProductsWithSortingEndpoint =
      "/home/products?skip=0&limit=10&sortBy=price&order=asc";
  static const String getSingleProductEndpoint = "/home/products/1";
  static const String productsFilterEndpoint = "/home/productsFilter";
  static const String searchProductEndpoint = "/home/productsFilter";
  static const String getAllProductsByCategoryEndpoint =
      "/home/products/category/smartphones?skip=0&limit=5";
  static const String getAllProductsByBrandEndpoint =
      "/home/products/brand/Essence?skip=0&limit=5";

  static const String addNewProductEndpoint = "/home/products";
  static const String updateProductPutEndpoint = "/home/products/1";
  static const String deleteProductEndpoint = "/home/products/1";

  static const String getAllCategoriesEndpoint = "/home/categories";
  static const String getCategoryNamesEndpoint = "/home/categories/names";

  static const String getAllBrandsEndpoint = "/home/brands";
  static const String getBrandsNamesEndpoint = "/home/brands/names";

  static const String getCartEndpoint = "/user/getCart";
  static const String addCartEndpoint = "/user/addCart";
  static const String deleteCartEndpoint = "/user/deleteCart";

  static const String getFavoriteEndpoint = "/user/getFavorite";
  static const String addFavoriteEndpoint = "/user/addFavorite";
  static const String deleteFavoriteEndpoint = "/user/deleteFavorite";
}
