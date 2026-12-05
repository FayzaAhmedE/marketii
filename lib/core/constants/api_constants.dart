abstract final class ApiConstants {
  static const String baseUrl = 'https://supermarket-dan1.onrender.com/api/v1';
  
  static const String signInEndpoint = "/auth/signIn";
  static const String signUpEndpoint = "/auth/signUp";
  static const String resetPassCode = "/auth/resetPassCode";
  static const String activeResetPass = "/auth/activeResetPass";
  static const String resetPassword = "/auth/resetPassword";

  static const String profileUserData = "/portfoilo/userData";
  static const String profileEditUserData = "/portfoilo/editUserData";

  static const String getProducts = "/home/products?skip=0&limit=10";
  static const String getAllProductsWithSorting = "/home/products?skip=0&limit=10&sortBy=price&order=asc";
  static const String getSingleProduct = "/home/products/1";
  static const String productsFilter = "/home/productsFilter";
  static const String searchProduct = "/home/productsFilter";
  static const String getAllProductsByCategory = "/home/products/category/smartphones?skip=0&limit=5";
  static const String getAllProductsByBrand = "/home/products/brand/Essence?skip=0&limit=5";
  
  static const String addNewProduct = "/home/products";
  static const String updateProductPut = "/home/products/1";
  static const String deleteProduct = "/home/products/1";


  static const String getAllCategories = "/home/categories";
  static const String getCategoryNames = "/home/categories/names";

  static const String getAllBrands = "/home/brands";
  static const String getBrandsNames = "/home/brands/names";

  static const String getCart = "/user/getCart";
  static const String addCart = "/user/addCart";
  static const String deleteCart = "/user/deleteCart";

  static const String getFavorite = "/user/getFavorite";
  static const String addFavorite = "/user/addFavorite";
  static const String deleteFavorite = "/user/deleteFavorite";
}
