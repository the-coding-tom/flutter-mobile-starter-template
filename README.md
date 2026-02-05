# Flutter Mobile App Starter Template

A production-ready Flutter starter following the official [Flutter Architecture Guide](https://docs.flutter.dev/app-architecture/guide).

## Architecture Overview

This project uses **Feature-First + Layered Architecture** with Riverpod for state management.

```
┌─────────────────────────────────────────────────────────────────┐
│                      UI LAYER                                   │
│  ┌─────────────┐    ┌─────────────┐                            │
│  │   Screens   │ ◄──│ Controllers │  (State + User Actions)    │
│  │  (Widgets)  │    │             │                            │
│  └─────────────┘    └──────┬──────┘                            │
├────────────────────────────┼────────────────────────────────────┤
│                      DOMAIN LAYER (optional)                    │
│                   ┌────────┴────────┐                          │
│                   │    Use-Cases    │  (Complex business logic) │
│                   └────────┬────────┘                          │
├────────────────────────────┼────────────────────────────────────┤
│                      DATA LAYER                                 │
│  ┌─────────────┐    ┌──────┴──────┐    ┌─────────────┐        │
│  │    DTOs     │ ◄──│ Repositories │ ◄──│  Services   │        │
│  │             │    │(Source of   │    │ (Raw API)   │        │
│  │             │    │   Truth)    │    │             │        │
│  └─────────────┘    └─────────────┘    └─────────────┘        │
└─────────────────────────────────────────────────────────────────┘
```

## Project Structure

```
lib/
├── main.dart
└── src/
    ├── core/                          # App-wide infrastructure
    │   ├── api/                       # Dio client, interceptors
    │   ├── config/                    # Environment configuration
    │   ├── exceptions/                # Base app exceptions
    │   ├── result/                    # Result type for error handling
    │   ├── routing/                   # GoRouter setup
    │   ├── storage/                   # Secure storage service
    │   └── health/                    # Health check provider
    │
    ├── features/                      # Feature modules
    │   └── auth/
    │       ├── data/
    │       │   ├── dto/               # Data Transfer Objects (API contracts)
    │       │   │   ├── login_request.dart
    │       │   │   └── login_response.dart
    │       │   ├── repositories/      # Source of truth, caching, coordination
    │       │   │   └── auth_repository.dart
    │       │   └── services/          # Raw API calls only
    │       │       └── auth_service.dart
    │       ├── domain/
    │       │   ├── exceptions/        # Typed business exceptions
    │       │   │   └── auth_exceptions.dart
    │       │   └── models/            # Business entities
    │       │       └── user.dart
    │       └── presentation/
    │           ├── login_screen.dart  # UI widget
    │           └── login_controller.dart  # UI state management
    │
    └── shared/                        # Cross-feature components
        ├── validators/                # Reusable form validators
        │   └── auth_validators.dart
        └── widgets/
```

## Layer Responsibilities

### Service (Data Layer)
**Purpose:** Raw external API calls. No business logic, no state.

```dart
// data/services/auth_service.dart
class AuthService {
  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post('/api/v1/auth/login', data: request.toJson());
    return LoginResponse.fromJson(response.data);
  }
}
```

### Repository (Data Layer)
**Purpose:** Source of truth. Handles caching, persistence, data transformation, and coordinates services. Returns `Result<T>` for explicit error handling.

```dart
// data/repositories/auth_repository.dart
class AuthRepository {
  Future<Result<User>> login(String email, String password) async {
    try {
      // Call service
      final response = await _authService.login(request);

      // Cache in memory
      _currentUser = response.user;

      // Persist to storage
      await _storage.saveAccessToken(response.accessToken);

      return Result.ok(response.user);
    } on DioException catch (e) {
      return Result.error(_mapDioException(e));
    }
  }
}
```

### Controller (Presentation Layer)
**Purpose:** UI state management. Handles loading states and delegates to repositories. Pattern matches on `Result<T>` from repositories. Input validation is done in the Screen's Form.

```dart
// presentation/login_controller.dart
@riverpod
class LoginController extends _$LoginController {
  Future<void> login(String email, String password) async {
    // Input validation handled by Form in Screen
    state = const AsyncValue.loading();
    final result = await ref.read(authRepositoryProvider).login(email, password);

    // Pattern match on Result
    state = switch (result) {
      Ok(value: final user) => AsyncValue.data(user),
      Failure(error: final error) => AsyncValue.error(error, StackTrace.current),
    };
  }
}
```

### Use-Case (Domain Layer) - OPTIONAL
**Purpose:** Complex business logic that spans multiple repositories or is reused across controllers.

> **Add use-cases only when needed.** Don't create them preemptively.

```dart
// domain/use_cases/transfer_money_use_case.dart
class TransferMoneyUseCase {
  final PaymentRepository _paymentRepo;
  final AccountRepository _accountRepo;

  Future<void> execute(double amount, String toAccount) async {
    final balance = await _accountRepo.getBalance();
    if (balance < amount) throw InsufficientFundsException();
    await _paymentRepo.transfer(amount, toAccount);
  }
}
```

## Where Does Logic Go?

| Logic Type | Location | Example |
|------------|----------|---------|
| **Input validation** | Screen (Form) | Email format, required fields |
| **API calls** | Service | HTTP requests, response parsing |
| **Caching** | Repository | In-memory cache, persistence |
| **Token management** | Repository | Save/refresh tokens |
| **Data transformation** | Repository | DTO → Domain model |
| **Simple business rules** | Repository | "Is user logged in?" |
| **Complex orchestration** | Use-Case | Multi-repo coordination |

### Decision Tree: Repository vs Use-Case

```
Is the logic...
├── Using a single repository? → Put in Repository
├── Coordinating multiple repositories? → Consider Use-Case
├── Reused across multiple controllers? → Consider Use-Case
└── Exceedingly complex? → Consider Use-Case
```

## Validation

This project uses [form_builder_validators](https://pub.dev/packages/form_builder_validators) for input validation. Validators are centralized in `shared/validators/` for reuse across screens.

### Validation Architecture

| Type | Location | Why |
|------|----------|-----|
| **Input format** | Screen (Form) | Instant inline feedback per field |
| **Schema/DTO** | DTO parsing | Freezed validates JSON structure |
| **Server errors** | Repository | 401, 409, network errors, etc. |

**Key principle:** Validate once, in the Screen. Controller trusts the Form.

### Shared Validators

```dart
// shared/validators/auth_validators.dart
class AuthValidators {
  static String? Function(String?) email() => FormBuilderValidators.compose([
    FormBuilderValidators.required(errorText: 'Email is required'),
    FormBuilderValidators.email(errorText: 'Enter a valid email'),
  ]);

  static String? Function(String?) password({int minLength = 8}) =>
    FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Password is required'),
      FormBuilderValidators.minLength(minLength,
        errorText: 'Minimum $minLength characters'),
    ]);
}
```

### Validation Flow

```
User taps "Submit"
        │
        ▼
┌─────────────────────────────────────┐
│              SCREEN                 │
│  Form.validate() using             │
│  AuthValidators.email()            │  ◄── Instant inline errors
│  AuthValidators.password()         │
└─────────────────┬───────────────────┘
                  │ ✓ Form valid
                  ▼
┌─────────────────────────────────────┐
│           CONTROLLER                │
│  • Set loading state               │  ◄── No validation (trusts Form)
│  • Call repository                 │
│  • Handle Result                   │
└─────────────────┬───────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│           REPOSITORY                │
│  • Make API call via service       │
│  • Return Result.ok or Result.error│  ◄── Server errors (401, 500, etc.)
└─────────────────┬───────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│            SCREEN                   │
│  • ref.listen for errors           │
│  • Show snackbar on error          │  ◄── Pattern match on exception type
│  • Navigate on success             │
└─────────────────────────────────────┘
```

### Example: Login Screen

**Screen** - Uses shared validators in Form:
```dart
TextFormField(
  controller: _emailController,
  validator: AuthValidators.email(),  // Reusable, DRY
),
TextFormField(
  controller: _passwordController,
  validator: AuthValidators.password(),
),

// Handle server errors with pattern matching
ref.listen(loginControllerProvider, (previous, next) {
  if (next.hasError) {
    final message = switch (next.error) {
      InvalidCredentialsException() => 'Wrong email or password',
      NetworkException() => 'No internet connection',
      _ => 'Something went wrong',
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
});
```

**Controller** - Simple, no validation:
```dart
Future<void> login(String email, String password) async {
  state = const AsyncValue.loading();
  final result = await ref.read(authRepositoryProvider).login(email, password);
  state = switch (result) {
    Ok(value: final user) => AsyncValue.data(user),
    Failure(error: final error) => AsyncValue.error(error, StackTrace.current),
  };
}
```

**Repository** - Returns Result with typed errors:
```dart
Future<Result<User>> login(String email, String password) async {
  try {
    final response = await _authService.login(request);
    return Result.ok(response.user);
  } on DioException catch (e) {
    if (e.response?.statusCode == 401) {
      return const Result.error(InvalidCredentialsException());
    }
    return Result.error(_mapDioException(e));
  }
}
```

## DTOs vs Domain Models

| Type | Location | Purpose |
|------|----------|---------|
| **DTO** | `data/dto/` | API contracts. Matches backend JSON structure. |
| **Domain Model** | `domain/` | Business entities. May differ from API structure. |

For simple cases, they can be identical. Separate them when:
- API structure differs from your app's needs
- You need to combine data from multiple APIs
- You want to isolate your domain from API changes

## Typed Exceptions

Use typed exceptions instead of generic `Exception` for better error handling:

```dart
// domain/exceptions/auth_exceptions.dart
sealed class AuthException implements Exception {
  final String message;
  const AuthException(this.message);
}

class InvalidEmailException extends AuthException { ... }
class InvalidCredentialsException extends AuthException { ... }
class NoRefreshTokenException extends AuthException { ... }
```

Handle in UI:

```dart
ref.listen(loginControllerProvider, (prev, next) {
  if (next.hasError) {
    final error = next.error;
    final message = switch (error) {
      InvalidEmailException() => 'Please enter a valid email',
      InvalidCredentialsException() => 'Wrong email or password',
      _ => 'Something went wrong',
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
});
```

## Error Handling with Result Pattern

This project uses Flutter's official [Result pattern](https://docs.flutter.dev/app-architecture/design-patterns/result) for explicit error handling. Instead of throwing exceptions, repositories return `Result<T>` which forces callers to handle both success and failure cases.

### Why Result Pattern?

| Approach | Pros | Cons |
|----------|------|------|
| **Exceptions** | Familiar, concise | Easy to forget try-catch, invisible in signatures |
| **Result pattern** | Explicit, type-safe | Slightly more verbose |

The Result pattern makes errors **visible in function signatures** and uses Dart's exhaustive pattern matching.

### Result Type

```dart
// core/result/result.dart
sealed class Result<T> {
  const factory Result.ok(T value) = Ok<T>._;
  const factory Result.error(Exception error) = Failure<T>._;
}

final class Ok<T> extends Result<T> { final T value; }
final class Failure<T> extends Result<T> { final Exception error; }
```

### Repository (returns Result)

```dart
Future<Result<User>> login(String email, String password) async {
  try {
    final response = await _authService.login(request);
    _currentUser = response.user;
    await _storage.saveAccessToken(response.accessToken);
    return Result.ok(response.user);
  } on DioException catch (e) {
    if (e.response?.statusCode == 401) {
      return const Result.error(InvalidCredentialsException());
    }
    return Result.error(_mapDioException(e));
  } catch (e) {
    return Result.error(UnknownException(e.toString()));
  }
}
```

### Controller (handles Result)

```dart
Future<void> login(String email, String password) async {
  // Input validation first
  final validationError = _validateInput(email, password);
  if (validationError != null) {
    state = AsyncValue.error(validationError, StackTrace.current);
    return;
  }

  state = const AsyncValue.loading();

  final result = await ref.read(authRepositoryProvider).login(email, password);

  // Pattern match on Result - exhaustive, type-safe
  state = switch (result) {
    Ok(value: final user) => AsyncValue.data(user),
    Failure(error: final error) => AsyncValue.error(error, StackTrace.current),
  };
}
```

### Helper Methods

```dart
// Get value or default
final user = result.getOrElse(defaultUser);

// Get value or null
final user = result.getOrNull();

// Transform success value
final name = result.map((user) => user.name);

// Handle both cases
result.fold(
  onOk: (user) => print('Welcome ${user.name}'),
  onError: (error) => print('Error: $error'),
);
```

## Tech Stack

| Purpose | Package |
|---------|---------|
| State Management | [Riverpod](https://riverpod.dev/) + riverpod_generator |
| Routing | [GoRouter](https://pub.dev/packages/go_router) |
| HTTP Client | [Dio](https://pub.dev/packages/dio) |
| Validation | [form_builder_validators](https://pub.dev/packages/form_builder_validators) |
| Immutable Models | [Freezed](https://pub.dev/packages/freezed) |
| JSON Serialization | [json_serializable](https://pub.dev/packages/json_serializable) |
| Secure Storage | [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage) |

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run code generation (required after modifying providers/models)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

## Adding a New Feature

1. **Create the folder structure:**
   ```
   lib/src/features/your_feature/
   ├── data/
   │   ├── dto/
   │   ├── repositories/
   │   └── services/
   ├── domain/
   │   └── exceptions/
   └── presentation/
   ```

2. **Create files in order:**
   - `domain/` - Entities and exceptions
   - `data/dto/` - Request/response DTOs
   - `data/services/` - API service
   - `data/repositories/` - Repository
   - `presentation/` - Controller and screen

3. **Run code generation:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Add routes** in `lib/src/core/routing/app_router.dart`

## Configuration

Environment configuration in `lib/src/core/config/app_config.dart`:

```dart
// Initialize before runApp()
AppConfig.initialize(Environment.dev);

// Access anywhere
final baseUrl = AppConfig.current.baseUrl;
```

| Environment | Base URL |
|-------------|----------|
| `dev` | `http://localhost:3000` |
| `staging` | `https://staging.example.com` |
| `prod` | `https://api.example.com` |

## References

- [Flutter Architecture Guide](https://docs.flutter.dev/app-architecture/guide) - Official Flutter documentation
- [Riverpod Documentation](https://riverpod.dev/) - State management
- [Andrea Bizzotto's Articles](https://codewithandrea.com/) - Flutter architecture patterns
