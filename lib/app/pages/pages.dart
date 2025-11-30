/// App Pages - All routable pages in one place.
///
/// This folder contains all pages that are accessible via routes.
/// Each page is a thin shell that may compose widgets from features.
///
/// ## Structure
/// ```
/// pages/
/// ├── splash/          → Route: /
/// ├── auth/            → Routes: /login, /register, /forgot-password
/// ├── home/            → Route: /home
/// ├── profile/         → Route: /profile
/// ├── settings/        → Route: /settings
/// └── dev/             → Routes: /dev, /dev/theme, /dev/components, etc.
/// ```
library;

// Splash
export 'splash/splash_page.dart';

// Auth
export 'auth/forgot_password_page.dart';
export 'auth/login_page.dart';
export 'auth/register_page.dart';

// Main
export 'home/home_page.dart';
export 'profile/profile_page.dart';
export 'settings/settings_page.dart';

// Dev
export 'dev/dev_components_page.dart';
export 'dev/dev_network_page.dart';
export 'dev/dev_page.dart';
export 'dev/dev_storage_page.dart';
export 'dev/dev_theme_page.dart';
