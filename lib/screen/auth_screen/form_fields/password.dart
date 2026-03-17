import 'package:formz/formz.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/formz_validation_mixin.dart';

// Define input validation errors
enum PasswordValidationError { empty,invalid }

extension PasswordValidationErrorTitle on PasswordValidationError {
  String get title {
    switch (this) { 
      case PasswordValidationError.empty:
        return 'Password cannot be empty';
      case PasswordValidationError.invalid:
        return 'Password must be between 6 and 20 characters long';
      default:
        return '';
    }
  }
}

// Extend FormzInput and provide the input type and error type.
class Password extends FormzInput<String, PasswordValidationError>  {
  // Call super.pure to represent an unmodified form input.
  const Password.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Password.dirty({String value = ''}) : super.dirty(value);

  // Override validator to handle validating a given input value.
  @override
  PasswordValidationError? validator(String value) {
    if (value.isEmpty) {
      return PasswordValidationError.empty;
    } else if (value.length < 6 || value.length > 20) {
      return PasswordValidationError.invalid;
    } else {
      return null;
    }
  }
  

}