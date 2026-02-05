# Core Infrastructure

This folder contains **shared infrastructure** used across all features. Code in `core/` is foundational — it provides low-level services and patterns that features depend on, but it doesn't contain feature-specific business logic.

## Organization Principles

Code in `core/` is organized by **functional domain** (network, storage, etc.) to keep related infrastructure together and make it easy to find where new code should go.

### When to Add Code to Core

✅ **Add to core/** if:
- It's used by multiple features
- It's infrastructure-level (HTTP, storage, routing, config)
- It provides a foundational pattern or utility (Result type, exceptions)
- It has no knowledge of specific features (auth, home, etc.)

❌ **Don't add to core/** if:
- It's used by only one feature → Put it in `features/<feature>/`
- It's feature-specific business logic → Put it in `features/<feature>/domain/`
- It's a reusable UI component → Put it in `shared/widgets/`
- It's reusable validation logic → Put it in `shared/validators/`

## Directory Structure

```
core/
├── network/              # External communication infrastructure
│   ├── http_client/      # Dio HTTP client configuration
│   │   ├── dio_client.dart           # Main Dio instance with interceptors
│   │   └── auth_interceptor.dart     # Automatic token refresh & injection
│   └── health/           # Server health monitoring
│       └── health_check_provider.dart # Periodic health check polling
│
├── storage/              # Data persistence infrastructure
│   └── secure_storage/   # Secure local storage
│       └── secure_storage_service.dart # Encrypted storage for tokens & user data
│
├── error/                # Error handling infrastructure
│   └── app_exceptions.dart # Base exception hierarchy (NetworkException, ApiException, etc.)
│
├── types/                # Foundational type patterns
│   └── result.dart       # Result<T> type for explicit success/error handling
│
├── routing/              # App navigation
│   └── app_router.dart   # GoRouter configuration with auth guards
│
└── config/               # Environment & app configuration
    └── app_config.dart   # Dev/staging/prod environment configs
```

## Adding New Infrastructure

As your app grows, use these guidelines to decide where new infrastructure goes:

### Network Infrastructure

**Goes in:** `core/network/<subdirectory>/`

**Examples:**
- WebSocket client → `core/network/websocket/`
- GraphQL client → `core/network/graphql/`
- Analytics tracking → `core/network/analytics/`
- Crash reporting → `core/network/crash_reporting/`
- API metrics polling → `core/network/metrics/`

### Storage Infrastructure

**Goes in:** `core/storage/<subdirectory>/`

**Examples:**
- SQLite database → `core/storage/database/`
- In-memory cache → `core/storage/cache/`
- SharedPreferences wrapper → `core/storage/preferences/`
- File storage → `core/storage/files/`

### Error Handling

**Goes in:** `core/error/`

**What belongs here:**
- Custom exception classes that extend `Exception`
- Error handling utilities (e.g., error mappers, error handlers)
- Failure classes (optional, for Clean Architecture)

**Examples:**
- `NetworkException`, `ServerException`, `TimeoutException` → All in `app_exceptions.dart`
- `ErrorHandler` class for mapping exceptions → `error_handler.dart`
- Domain failures → `failures.dart` (optional)

**Note:** Exceptions represent **what went wrong**. They're thrown when operations fail.

### Type Patterns

**Goes in:** `core/types/`

**What belongs here:**
- Functional programming patterns (Result, Either, Option)
- Generic wrapper types (Paginated, AsyncValue)
- Type aliases and utility types

**Examples:**
- `Result<T>` type → `result.dart`
- `Paginated<T>` wrapper → `paginated.dart` (future)
- `AsyncValue<T>` state wrapper → `async_value.dart` (future)
- `Optional<T>` type → `optional.dart` (future)

**Note:** Types represent **how we handle outcomes**. Result wraps both success and failure cases.

**Key Distinction:**
- `Exception` (in `error/`) = What failed
- `Result<T>` (in `types/`) = Container for success OR failure
- Example: `Result<User>` can hold `Ok(user)` OR `Failure(InvalidCredentialsException)`

### Other Infrastructure

**Examples:**
- Logging framework → `core/logging/`
- Authentication state management → `core/auth/` (if used across features)
- Push notifications → `core/notifications/`
- Permissions handling → `core/permissions/`
- Dependency injection → `core/di/` (if not using Riverpod)

## Import Patterns

### From Features to Core
```dart
// From features/auth/ to core/network/
import '../../../../core/network/http_client/dio_client.dart';

// From features/auth/ to core/storage/
import '../../../../core/storage/secure_storage/secure_storage_service.dart';

// From features/auth/ to core/error/
import '../../../../core/error/app_exceptions.dart';

// From features/auth/ to core/types/
import '../../../../core/types/result.dart';
```

### Within Core
```dart
// From core/network/http_client/ to core/storage/
import '../../storage/secure_storage/secure_storage_service.dart';

// From core/network/http_client/ to core/config/
import '../../config/app_config.dart';

// From core/types/ to core/error/ (Result uses Exceptions)
import '../error/app_exceptions.dart';
```

### From Core to Features
❌ **Never import from features/** — Core should be feature-agnostic. If you need feature code in core, refactor it to be generic or move it out of core.

## Architecture Layers

```
┌──────────────────────────────────────┐
│  Features (auth, home, trips)        │  ← Feature-specific logic
├──────────────────────────────────────┤
│  Shared (validators, widgets)        │  ← Reusable helpers
├──────────────────────────────────────┤
│  Core (network, storage, config)     │  ← Infrastructure (YOU ARE HERE)
└──────────────────────────────────────┘
```

## Design Philosophy

**Core infrastructure should be:**
1. **Reusable** — Used by multiple features or layers
2. **Stable** — Changes rarely; features depend on it
3. **Generic** — No feature-specific logic
4. **Well-tested** — Critical path for all features

**Example Decision Tree:**

Q: I need to add SQLite for offline data. Where does it go?
- Is it storage? → Yes → `core/storage/`
- Specific subdirectory? → `database/`
- **Answer:** `core/storage/database/`

Q: I need to add a custom `PaymentFailedException`. Where does it go?
- Is it an exception? → Yes → `core/error/`
- **Answer:** Add to `core/error/app_exceptions.dart`

Q: I need to add a `Paginated<T>` wrapper type. Where does it go?
- Is it a type pattern? → Yes → `core/types/`
- **Answer:** `core/types/paginated.dart`

Q: I need to add a custom button widget used across features. Where does it go?
- Is it infrastructure? → No, it's UI
- Is it shared across features? → Yes
- **Answer:** `shared/widgets/`

Q: I need to add a User repository. Where does it go?
- Is it feature-specific? → Yes (only auth uses it)
- **Answer:** `features/auth/data/repositories/`

## Related Documentation

- Architecture Overview: See project root README.md
- Feature Structure: See `features/README.md`
- Shared Components: See `shared/README.md`
