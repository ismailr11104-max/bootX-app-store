class ApiConstance {
  static const String baseUrl = 'https://bootx-store-api-1.onrender.com/';
  static const String authSignIn = 'api/auth/login';
  static const String authSignUp = 'api/auth/register';
  static const String authRefresh = 'api/auth/refresh';
  static const String products = '/api/products/all';
  static const String productDetails = '/api/products';
  static const String categories = '/api/categories';
  static const String search = '/api/search';
<<<<<<< Updated upstream
=======
  static const String favorites = '/api/favorites';
  static const String removeFavorite = '/api/favorites/{productId}';
  static const String cart = '/api/cart';
  static String removeCartItem(String productId) => '/api/cart/$productId';
  static String updateCartItem(String productId) => '/api/cart/$productId';
  static const String authProfile = 'api/auth/profile';
  static const String filterProducts = 'api/products/filter';
>>>>>>> Stashed changes
}
