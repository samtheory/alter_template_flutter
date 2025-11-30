// Core module exports
//
// This file exports all core functionality including:
// - Constants and configuration
// - Environment settings
// - Error handling
// - Extensions
// - Logging
// - Network utilities
// - Services
// - Utils
// - Theme
// - Providers
library;

// Constants
export 'constants/app_constants.dart';
export 'constants/api_constants.dart';
export 'constants/storage_keys.dart';

// Config
export 'config/app_config.dart';
export 'config/env.dart';
export 'config/injectable_config.dart';

// Error handling
export 'error/failures.dart';
export 'error/exceptions.dart';
export 'error/error_handler.dart';

// Extensions
export 'extensions/context_extensions.dart';
export 'extensions/string_extensions.dart';
export 'extensions/date_extensions.dart';
export 'extensions/async_value_extensions.dart';

// Logging
export 'logging/app_logger.dart';
export 'logging/riverpod_logger.dart';

// Network
export 'network/api_client.dart';
export 'network/interceptors/auth_interceptor.dart' hide VoidCallback;
export 'network/interceptors/error_interceptor.dart';
export 'network/network_info.dart';

// Services
export 'services/overlay_service.dart';
export 'services/storage_service.dart';
export 'services/permission_service.dart';
export 'services/connectivity_service.dart';

// Utils
export 'utils/app_initializer.dart';
export 'utils/validators.dart';
export 'utils/debouncer.dart' hide VoidCallback;
export 'utils/typedefs.dart';

// Responsive
export 'responsive/app_breakpoints.dart';
export 'responsive/responsive_utils.dart';

// Database
export 'database/database_service.dart';

// Theme
export 'theme/theme_provider.dart';

// Providers
export 'providers/connectivity_provider.dart';
export 'providers/permission_provider.dart';
