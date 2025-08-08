class AppConstants {
  // App Information
  static const String appName = 'E-Commerce';
  static const String appVersion = '1.0.0';
  
  // API Endpoints
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = 'v1';
  
  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String forgotPasswordEndpoint = '/auth/forgot-password';
  static const String resetPasswordEndpoint = '/auth/reset-password';
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/categories';
  static const String cartEndpoint = '/cart';
  static const String wishlistEndpoint = '/wishlist';
  static const String ordersEndpoint = '/orders';
  static const String profileEndpoint = '/profile';
  static const String reviewsEndpoint = '/reviews';
  
  // Local Storage Keys
  static const String tokenKey = 'token';
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'theme';
  static const String languageKey = 'language';
  static const String onboardingKey = 'onboarding';
  static const String cartKey = 'cart';
  static const String cartDataKey = 'cart_data';
  static const String wishlistKey = 'wishlist';
  static const String wishlistDataKey = 'wishlist_data';
  
  // Pagination
  static const int itemsPerPage = 10;
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // Animation Durations
  static const int splashDuration = 2000; // 2 seconds
  static const int pageTransitionDuration = 300; // 300 milliseconds
  static const int buttonAnimationDuration = 200; // 200 milliseconds
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 20;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 20;
  
  // Product Categories
  static const List<String> categories = [
    'All',
    'Fashion',
    'Electronics',
    'Home & Garden',
    'Beauty & Health',
    'Sports & Outdoors',
    'Books & Media',
    'Toys & Games',
    'Automotive',
    'Grocery',
  ];
  
  // Sort Options
  static const List<String> sortOptions = [
    'Popularity',
    'Price: Low to High',
    'Price: High to Low',
    'Newest First',
    'Rating',
    'Discount',
  ];
  
  // Filter Options
  static const List<String> filterOptions = [
    'On Sale',
    'In Stock',
    'Free Shipping',
    'Rating 4+',
    'Price Range',
  ];
  
  // Payment Methods
  static const List<String> paymentMethods = [
    'Credit/Debit Card',
    'PayPal',
    'Apple Pay',
    'Google Pay',
    'Cash on Delivery',
  ];
  
  // Order Status
  static const List<String> orderStatus = [
    'Pending',
    'Processing',
    'Shipped',
    'Delivered',
    'Cancelled',
    'Returned',
  ];
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your internet connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String unknownErrorMessage = 'An unknown error occurred. Please try again.';
  static const String timeoutErrorMessage = 'Request timed out. Please try again.';
  static const String authErrorMessage = 'Authentication failed. Please login again.';
  static const String validationErrorMessage = 'Please check your input and try again.';
  
  // Success Messages
  static const String loginSuccessMessage = 'Login successful!';
  static const String registerSuccessMessage = 'Registration successful!';
  static const String passwordResetSuccessMessage = 'Password reset email sent!';
  static const String addToCartSuccessMessage = 'Product added to cart!';
  static const String addToWishlistSuccessMessage = 'Product added to wishlist!';
  static const String orderPlacedSuccessMessage = 'Order placed successfully!';
  static const String profileUpdateSuccessMessage = 'Profile updated successfully!';
  
  // Empty State Messages
  static const String emptyCartMessage = 'Your cart is empty';
  static const String emptyWishlistMessage = 'Your wishlist is empty';
  static const String emptyOrdersMessage = 'You have no orders yet';
  static const String emptySearchResultsMessage = 'No products found';
  static const String emptyNotificationsMessage = 'You have no notifications';
  
  // Button Text
  static const String continueShoppingText = 'Continue Shopping';
  static const String addToCartText = 'Add to Cart';
  static const String buyNowText = 'Buy Now';
  static const String checkoutText = 'Checkout';
  static const String placeOrderText = 'Place Order';
  static const String loginText = 'Login';
  static const String registerText = 'Register';
  static const String forgotPasswordText = 'Forgot Password?';
  static const String resetPasswordText = 'Reset Password';
  static const String saveText = 'Save';
  static const String updateText = 'Update';
  static const String deleteText = 'Delete';
  static const String cancelText = 'Cancel';
  static const String confirmText = 'Confirm';
  static const String applyText = 'Apply';
  static const String clearText = 'Clear';
  static const String filterText = 'Filter';
  static const String sortText = 'Sort';
  static const String searchText = 'Search';
  static const String viewAllText = 'View All';
  
  // Placeholder Text
  static const String searchPlaceholder = 'Search products...';
  static const String emailPlaceholder = 'Email';
  static const String passwordPlaceholder = 'Password';
  static const String usernamePlaceholder = 'Username';
  static const String firstNamePlaceholder = 'First Name';
  static const String lastNamePlaceholder = 'Last Name';
  static const String phonePlaceholder = 'Phone Number';
  static const String addressPlaceholder = 'Address';
  static const String cityPlaceholder = 'City';
  static const String statePlaceholder = 'State';
  static const String zipPlaceholder = 'ZIP Code';
  static const String countryPlaceholder = 'Country';
  static const String cardNumberPlaceholder = 'Card Number';
  static const String cardHolderPlaceholder = 'Card Holder Name';
  static const String expiryDatePlaceholder = 'MM/YY';
  static const String cvvPlaceholder = 'CVV';
  static const String reviewPlaceholder = 'Write your review here...';
  
  // Regular Expressions
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String passwordRegex = r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d]{8,}$';
  static const String phoneRegex = r'^\+?[0-9]{10,15}$';
  static const String zipRegex = r'^[0-9]{5,6}$';
  static const String cardNumberRegex = r'^[0-9]{16}$';
  static const String expiryDateRegex = r'^(0[1-9]|1[0-2])\/([0-9]{2})$';
  static const String cvvRegex = r'^[0-9]{3,4}$';
}