# Product Catalogue

A Flutter product catalogue that loads products from
[DummyJSON](https://dummyjson.com/products). Users can search, filter, view
product details, and save favourite products.

## Features

- Responsive product grid
- Product details screen
- Live substring search by product name
- Category filtering
- Add and remove favourites
- Favourites list with local persistence
- Loading, error, retry, and empty states
- Light and dark themes based on the device setting

## Screenshots

### Light Mode

| Product List | Product Details | Favourites |
|---|---|---|
| <img src="screenshots/product%20list%20screen%20light.png" width="240" alt="Product list in light mode"> | <img src="screenshots/product%20details%20screen%20light.png" width="240" alt="Product details in light mode"> | <img src="screenshots/favourite%20products%20screen%20light.png" width="240" alt="Favourite products in light mode"> |

### Dark Mode

| Product List | Product Details | Favourites |
|---|---|---|
| <img src="screenshots/product%20list%20sceen%20dark.png" width="240" alt="Product list in dark mode"> | <img src="screenshots/product%20details%20screen%20dark.png" width="240" alt="Product details in dark mode"> | <img src="screenshots/favourite%20product%20screen%20dark.png" width="240" alt="Favourite products in dark mode"> |

## Development Environment

- Flutter `3.38.5`
- Dart `3.10.4`

## Setup

### Requirements

- Flutter SDK
- Android Studio or Visual Studio Code
- Android emulator or physical device
- Git

Check the Flutter installation:

```bash
flutter doctor
```

Clone the project and install dependencies:

```bash
git clone https://github.com/EnoshPerera/product_catalogue_app.git
cd product_catalogue_app
flutter pub get
```

Run the application:

```bash
flutter run
```

Build a release APK:

```bash
flutter build apk --release
```

The APK will be created at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Architecture

The project uses a feature-first structure:

```text
lib/
├── core/                       # Theme, network, constants and configuration
├── features/products/
│   ├── data/                   # API, mock data, models and persistence
│   ├── domain/                 # Entity, repository contract and use case
│   └── presentation/
│       ├── bloc/               # Product events and state
│       ├── screens/            # List, details and favourites screens
│       └── widgets/            # Reusable product widgets
├── main.dart
└── main_navigation_screen.dart
```

### State management

`ProductBloc` manages product loading, search, category selection and
favourites. Bottom-navigation selection uses local widget state because it is
only needed by the navigation screen.

### API integration

Products are loaded from:

```text
GET https://dummyjson.com/products
```

The flow is:

```text
API client → Data source → Repository → Use case → BLoC → UI
```

The selected product is passed to the details screen through `Navigator.push`.
Search is performed locally on the loaded products.

Favourite product IDs are saved with SharedPreferences and restored when the
application starts.

## Testing UI States

Change `productDataMode` in `lib/core/config/app_config.dart`:

This is in development/enhancements/error_checks branch

```dart
static const productDataMode = ProductDataMode.api;
```

Available values:

- `api` — loads products from DummyJSON
- `mock` — loads `assets/mock/products.json`
- `empty` — displays the empty catalogue state
- `error` — displays the error message and retry button

Restore `ProductDataMode.api` before building the final APK.

Run checks:

```bash
flutter analyze
flutter test
```

## Assumptions

- An internet connection is available when using the live API.
- The product-list response contains enough information for the details screen.
- Product IDs remain stable and unique.
- Prices are displayed in US dollars.
- The app follows the device light or dark theme.

## Challenges

- A shared `ProductBloc` keeps favourites synchronized between screens.
- Only favourite IDs are persisted to avoid storing stale product data.
- Mock modes make loading, error and empty states easy to test.

## Possible Improvements

- Pagination for larger catalogues
- Advanced sorting and filters
- Offline product caching
- Manual theme selection
- More widget and navigation tests
- Localization and currency formatting

## Submission

The final submission includes:

- Git repository link
- Release APK
- Demo video
- Screenshots or screen recording
- Complete Git commit history
