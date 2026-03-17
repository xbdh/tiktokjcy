import 'package:formz/formz.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/formz_validation_mixin.dart';

// Define input validation errors
enum EmailValidationError { 
  empty ,
  invalid
}

extension EmailValidationErrorTitle on EmailValidationError {
  String get title {
    switch (this) {
      case EmailValidationError.empty:
        return 'Email cannot be empty';
      case EmailValidationError.invalid:
        return 'Invalid email format';
      default:
        return '';
    }
  }
}

// Extend FormzInput and provide the input type and error type.
class Email extends FormzInput<String, EmailValidationError> {
  // Call super.pure to represent an unmodified form input.
  const Email.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Email.dirty({String value = ''}) : super.dirty(value);

 static final _emailRegex = RegExp(
    r'^(([\w-]+\.)+[\w-]+|([a-zA-Z]|[\w-]{2,}))@((([0-1]?'
    r'[0-9]{1,2}|25[0-5]|2[0-4][0-9])\.([0-1]?[0-9]{1,2}|25[0-5]|2[0-4][0-9])\.'
    r'([0-1]?[0-9]{1,2}|25[0-5]|2[0-4][0-9])\.([0-1]?[0-9]{1,2}|25[0-5]|2[0-4][0-9])'
    r')|([a-zA-Z]+[\w-]+\.)+[a-zA-Z]{2,4})$',
  );

  // Override validator to handle validating a given input value.
  @override
  EmailValidationError? validator(String value) {
    return value.isEmpty ? EmailValidationError.empty : !_emailRegex.hasMatch(value) ? EmailValidationError.invalid : null;
  }
  
 
}