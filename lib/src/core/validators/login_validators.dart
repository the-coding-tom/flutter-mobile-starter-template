import 'package:form_builder_validators/form_builder_validators.dart';

/// Reusable validators for login forms.
///
/// Use these in TextFormField.validator for instant inline feedback.
/// Example:
/// ```dart
/// TextFormField(
///   validator: LoginValidators.email(),
/// )
/// ```
class LoginValidators {
  LoginValidators._();

  /// Email validator - checks required and valid format.
  static String? Function(String?) email({
    String requiredError = 'Email is required',
    String formatError = 'Enter a valid email',
  }) =>
      FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: requiredError),
        FormBuilderValidators.email(errorText: formatError),
      ]);

  /// Password validator - checks required and minimum length.
  static String? Function(String?) password({
    int minLength = 8,
    String requiredError = 'Password is required',
    String? minLengthError,
  }) =>
      FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: requiredError),
        FormBuilderValidators.minLength(
          minLength,
          errorText: minLengthError ?? 'Minimum $minLength characters',
        ),
      ]);

  /// Username validator - checks required and minimum length.
  static String? Function(String?) username({
    int minLength = 3,
    String requiredError = 'Username is required',
    String? minLengthError,
  }) =>
      FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: requiredError),
        FormBuilderValidators.minLength(
          minLength,
          errorText: minLengthError ?? 'Minimum $minLength characters',
        ),
      ]);

  /// Required field validator.
  static String? Function(String?) required({
    String errorText = 'This field is required',
  }) =>
      FormBuilderValidators.required(errorText: errorText);
}
