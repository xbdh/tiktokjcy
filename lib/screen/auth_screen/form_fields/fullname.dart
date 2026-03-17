import 'dart:convert';

import 'package:formz/formz.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/formz_validation_mixin.dart';
// Define input validation errors
enum FullnameValidationError { 
  empty,
  invalid,
}

// Extension to provide a user-friendly title for the error
extension FullnameValidationErrorTitle on FullnameValidationError {
  String get title {
    switch (this) {
      case FullnameValidationError.empty:
        return 'Full name cannot be empty';
      case FullnameValidationError.invalid:
        return 'Full name must be at least 3 characters long';
      default:
        return '';
    }
  }
}

// Extend FormzInput and provide the input type and error type.
class Fullname extends FormzInput<String, FullnameValidationError>{
  // Call super.pure to represent an unmodified form input.
  const Fullname.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Fullname.dirty({String value = ''}) : super.dirty(value);
  //static final _nameRegex = RegExp(r'^[A-Z][a-zA-Z]*(?: [A-Z][a-zA-Z]*)?$');


  // Override validator to handle validating a given input value.
  @override
  FullnameValidationError? validator(String value) {
    if (value.isEmpty) {
      return FullnameValidationError.empty;
    }
    // Check if the name is at least 3 characters long
    if (value.length < 3) {
      return FullnameValidationError.invalid;
    }
    // You can add more validation rules here if needed
    return null; // Return null if the input is valid
  }
  
}
 