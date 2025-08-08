# E-Commerce Mobile Application

A comprehensive, modern E-commerce mobile application built with Flutter. This application follows clean architecture principles and uses the BLoC pattern for state management.

## Features

- **User Authentication**: Login, register, and password reset functionality
- **Product Catalog**: Browse products by categories with search functionality
- **Product Details**: View product details with image gallery and reviews
- **Shopping Cart**: Add products to cart with quantity management
- **Wishlist**: Save favorite products for later
- **Checkout Process**: Multiple payment options
- **Order History**: Track orders and view order history
- **User Profile**: Manage user profile information
- **Push Notifications**: Receive notifications for orders and promotions
- **Product Filtering**: Filter and sort products by various criteria
- **Ratings and Reviews**: Rate products and leave reviews

## Architecture

This project follows clean architecture principles with a feature-based folder structure:

```
lib/
├── core/                  # Shared functionality across the app
│   ├── config/            # App configuration
│   ├── constants/         # App constants
│   ├── errors/            # Error handling
│   ├── network/           # Network related code
│   ├── theme/             # App theme
│   ├── utils/             # Utility functions
│   └── widgets/           # Shared widgets
├── features/              # App features
│   ├── auth/              # Authentication feature
│   │   ├── data/          # Data layer
│   │   ├── domain/        # Domain layer
│   │   └── presentation/  # Presentation layer
│   ├── home/              # Home feature
│   ├── product/           # Product feature
│   ├── cart/              # Cart feature
│   ├── profile/           # Profile feature
│   ├── wishlist/          # Wishlist feature
│   ├── checkout/          # Checkout feature
│   └── orders/            # Orders feature
```

Each feature follows the clean architecture pattern with three layers:

1. **Data Layer**: Responsible for data retrieval from remote or local sources
2. **Domain Layer**: Contains business logic and use cases
3. **Presentation Layer**: Handles UI and user interactions

## State Management

This project uses the BLoC (Business Logic Component) pattern for state management. Each feature has its own BLoC that manages the state of that feature.

## Getting Started

### Prerequisites

- Flutter SDK (version 3.8.0 or higher)
- Dart SDK (version 3.8.0 or higher)
- Android Studio / VS Code
- Android SDK / Xcode (for iOS development)

### Installation

1. Clone the repository

```bash
git clone https://github.com/yourusername/e_commerce.git
cd e_commerce
```

2. Install dependencies

```bash
flutter pub get
```

3. Configure environment variables

Update the values in the `.env` file with your own configuration.

4. Run the app

```bash
flutter run
```

## Building for Production

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
