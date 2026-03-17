// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignUpState {
  String get fullname;
  String get email;
  String get password;
  SignUpSubmissionStatus get submissionStatus;
  String get fullnameValidationMessage;
  String get emailValidationMessage;
  String get passwordValidationMessage;
  bool get showPassword;
  String? get avatarUrl;

  /// Create a copy of SignUpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignUpStateCopyWith<SignUpState> get copyWith =>
      _$SignUpStateCopyWithImpl<SignUpState>(this as SignUpState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignUpState &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.fullnameValidationMessage,
                    fullnameValidationMessage) ||
                other.fullnameValidationMessage == fullnameValidationMessage) &&
            (identical(other.emailValidationMessage, emailValidationMessage) ||
                other.emailValidationMessage == emailValidationMessage) &&
            (identical(other.passwordValidationMessage,
                    passwordValidationMessage) ||
                other.passwordValidationMessage == passwordValidationMessage) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fullname,
      email,
      password,
      submissionStatus,
      fullnameValidationMessage,
      emailValidationMessage,
      passwordValidationMessage,
      showPassword,
      avatarUrl);

  @override
  String toString() {
    return 'SignUpState(fullname: $fullname, email: $email, password: $password, submissionStatus: $submissionStatus, fullnameValidationMessage: $fullnameValidationMessage, emailValidationMessage: $emailValidationMessage, passwordValidationMessage: $passwordValidationMessage, showPassword: $showPassword, avatarUrl: $avatarUrl)';
  }
}

/// @nodoc
abstract mixin class $SignUpStateCopyWith<$Res> {
  factory $SignUpStateCopyWith(
          SignUpState value, $Res Function(SignUpState) _then) =
      _$SignUpStateCopyWithImpl;
  @useResult
  $Res call(
      {String fullname,
      String email,
      String password,
      SignUpSubmissionStatus submissionStatus,
      String fullnameValidationMessage,
      String emailValidationMessage,
      String passwordValidationMessage,
      bool showPassword,
      String? avatarUrl});
}

/// @nodoc
class _$SignUpStateCopyWithImpl<$Res> implements $SignUpStateCopyWith<$Res> {
  _$SignUpStateCopyWithImpl(this._self, this._then);

  final SignUpState _self;
  final $Res Function(SignUpState) _then;

  /// Create a copy of SignUpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullname = null,
    Object? email = null,
    Object? password = null,
    Object? submissionStatus = null,
    Object? fullnameValidationMessage = null,
    Object? emailValidationMessage = null,
    Object? passwordValidationMessage = null,
    Object? showPassword = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(_self.copyWith(
      fullname: null == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      submissionStatus: null == submissionStatus
          ? _self.submissionStatus
          : submissionStatus // ignore: cast_nullable_to_non_nullable
              as SignUpSubmissionStatus,
      fullnameValidationMessage: null == fullnameValidationMessage
          ? _self.fullnameValidationMessage
          : fullnameValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      emailValidationMessage: null == emailValidationMessage
          ? _self.emailValidationMessage
          : emailValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      passwordValidationMessage: null == passwordValidationMessage
          ? _self.passwordValidationMessage
          : passwordValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      showPassword: null == showPassword
          ? _self.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SignUpState].
extension SignUpStatePatterns on SignUpState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SignUpState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignUpState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SignUpState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignUpState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SignUpState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignUpState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String fullname,
            String email,
            String password,
            SignUpSubmissionStatus submissionStatus,
            String fullnameValidationMessage,
            String emailValidationMessage,
            String passwordValidationMessage,
            bool showPassword,
            String? avatarUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignUpState() when $default != null:
        return $default(
            _that.fullname,
            _that.email,
            _that.password,
            _that.submissionStatus,
            _that.fullnameValidationMessage,
            _that.emailValidationMessage,
            _that.passwordValidationMessage,
            _that.showPassword,
            _that.avatarUrl);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String fullname,
            String email,
            String password,
            SignUpSubmissionStatus submissionStatus,
            String fullnameValidationMessage,
            String emailValidationMessage,
            String passwordValidationMessage,
            bool showPassword,
            String? avatarUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignUpState():
        return $default(
            _that.fullname,
            _that.email,
            _that.password,
            _that.submissionStatus,
            _that.fullnameValidationMessage,
            _that.emailValidationMessage,
            _that.passwordValidationMessage,
            _that.showPassword,
            _that.avatarUrl);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String fullname,
            String email,
            String password,
            SignUpSubmissionStatus submissionStatus,
            String fullnameValidationMessage,
            String emailValidationMessage,
            String passwordValidationMessage,
            bool showPassword,
            String? avatarUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SignUpState() when $default != null:
        return $default(
            _that.fullname,
            _that.email,
            _that.password,
            _that.submissionStatus,
            _that.fullnameValidationMessage,
            _that.emailValidationMessage,
            _that.passwordValidationMessage,
            _that.showPassword,
            _that.avatarUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SignUpState implements SignUpState {
  const _SignUpState(
      {required this.fullname,
      required this.email,
      required this.password,
      required this.submissionStatus,
      required this.fullnameValidationMessage,
      required this.emailValidationMessage,
      required this.passwordValidationMessage,
      required this.showPassword,
      this.avatarUrl});

  @override
  final String fullname;
  @override
  final String email;
  @override
  final String password;
  @override
  final SignUpSubmissionStatus submissionStatus;
  @override
  final String fullnameValidationMessage;
  @override
  final String emailValidationMessage;
  @override
  final String passwordValidationMessage;
  @override
  final bool showPassword;
  @override
  final String? avatarUrl;

  /// Create a copy of SignUpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignUpStateCopyWith<_SignUpState> get copyWith =>
      __$SignUpStateCopyWithImpl<_SignUpState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignUpState &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.fullnameValidationMessage,
                    fullnameValidationMessage) ||
                other.fullnameValidationMessage == fullnameValidationMessage) &&
            (identical(other.emailValidationMessage, emailValidationMessage) ||
                other.emailValidationMessage == emailValidationMessage) &&
            (identical(other.passwordValidationMessage,
                    passwordValidationMessage) ||
                other.passwordValidationMessage == passwordValidationMessage) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fullname,
      email,
      password,
      submissionStatus,
      fullnameValidationMessage,
      emailValidationMessage,
      passwordValidationMessage,
      showPassword,
      avatarUrl);

  @override
  String toString() {
    return 'SignUpState(fullname: $fullname, email: $email, password: $password, submissionStatus: $submissionStatus, fullnameValidationMessage: $fullnameValidationMessage, emailValidationMessage: $emailValidationMessage, passwordValidationMessage: $passwordValidationMessage, showPassword: $showPassword, avatarUrl: $avatarUrl)';
  }
}

/// @nodoc
abstract mixin class _$SignUpStateCopyWith<$Res>
    implements $SignUpStateCopyWith<$Res> {
  factory _$SignUpStateCopyWith(
          _SignUpState value, $Res Function(_SignUpState) _then) =
      __$SignUpStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String fullname,
      String email,
      String password,
      SignUpSubmissionStatus submissionStatus,
      String fullnameValidationMessage,
      String emailValidationMessage,
      String passwordValidationMessage,
      bool showPassword,
      String? avatarUrl});
}

/// @nodoc
class __$SignUpStateCopyWithImpl<$Res> implements _$SignUpStateCopyWith<$Res> {
  __$SignUpStateCopyWithImpl(this._self, this._then);

  final _SignUpState _self;
  final $Res Function(_SignUpState) _then;

  /// Create a copy of SignUpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullname = null,
    Object? email = null,
    Object? password = null,
    Object? submissionStatus = null,
    Object? fullnameValidationMessage = null,
    Object? emailValidationMessage = null,
    Object? passwordValidationMessage = null,
    Object? showPassword = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(_SignUpState(
      fullname: null == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      submissionStatus: null == submissionStatus
          ? _self.submissionStatus
          : submissionStatus // ignore: cast_nullable_to_non_nullable
              as SignUpSubmissionStatus,
      fullnameValidationMessage: null == fullnameValidationMessage
          ? _self.fullnameValidationMessage
          : fullnameValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      emailValidationMessage: null == emailValidationMessage
          ? _self.emailValidationMessage
          : emailValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      passwordValidationMessage: null == passwordValidationMessage
          ? _self.passwordValidationMessage
          : passwordValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      showPassword: null == showPassword
          ? _self.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$SignUpEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SignUpEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent()';
  }
}

/// @nodoc
class $SignUpEventCopyWith<$Res> {
  $SignUpEventCopyWith(SignUpEvent _, $Res Function(SignUpEvent) __);
}

/// Adds pattern-matching-related methods to [SignUpEvent].
extension SignUpEventPatterns on SignUpEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(EmailUnfocused value)? emailUnfocused,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(PasswordUnfocused value)? passwordUnfocused,
    TResult Function(FullnameChanged value)? fullnameChanged,
    TResult Function(FullnameUnfocused value)? fullnameUnfocused,
    TResult Function(UsernameChanged value)? usernameChanged,
    TResult Function(UsernameUnfocused value)? usernameUnfocused,
    TResult Function(PasswordVisibilityToggled value)?
        passwordVisibilityToggled,
    TResult Function(Reset value)? reset,
    TResult Function(CreateAccount value)? createAccount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused(_that);
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused(_that);
      case FullnameChanged() when fullnameChanged != null:
        return fullnameChanged(_that);
      case FullnameUnfocused() when fullnameUnfocused != null:
        return fullnameUnfocused(_that);
      case UsernameChanged() when usernameChanged != null:
        return usernameChanged(_that);
      case UsernameUnfocused() when usernameUnfocused != null:
        return usernameUnfocused(_that);
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled(_that);
      case Reset() when reset != null:
        return reset(_that);
      case CreateAccount() when createAccount != null:
        return createAccount(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(EmailUnfocused value) emailUnfocused,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(PasswordUnfocused value) passwordUnfocused,
    required TResult Function(FullnameChanged value) fullnameChanged,
    required TResult Function(FullnameUnfocused value) fullnameUnfocused,
    required TResult Function(UsernameChanged value) usernameChanged,
    required TResult Function(UsernameUnfocused value) usernameUnfocused,
    required TResult Function(PasswordVisibilityToggled value)
        passwordVisibilityToggled,
    required TResult Function(Reset value) reset,
    required TResult Function(CreateAccount value) createAccount,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged():
        return emailChanged(_that);
      case EmailUnfocused():
        return emailUnfocused(_that);
      case PasswordChanged():
        return passwordChanged(_that);
      case PasswordUnfocused():
        return passwordUnfocused(_that);
      case FullnameChanged():
        return fullnameChanged(_that);
      case FullnameUnfocused():
        return fullnameUnfocused(_that);
      case UsernameChanged():
        return usernameChanged(_that);
      case UsernameUnfocused():
        return usernameUnfocused(_that);
      case PasswordVisibilityToggled():
        return passwordVisibilityToggled(_that);
      case Reset():
        return reset(_that);
      case CreateAccount():
        return createAccount(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(EmailUnfocused value)? emailUnfocused,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(PasswordUnfocused value)? passwordUnfocused,
    TResult? Function(FullnameChanged value)? fullnameChanged,
    TResult? Function(FullnameUnfocused value)? fullnameUnfocused,
    TResult? Function(UsernameChanged value)? usernameChanged,
    TResult? Function(UsernameUnfocused value)? usernameUnfocused,
    TResult? Function(PasswordVisibilityToggled value)?
        passwordVisibilityToggled,
    TResult? Function(Reset value)? reset,
    TResult? Function(CreateAccount value)? createAccount,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused(_that);
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused(_that);
      case FullnameChanged() when fullnameChanged != null:
        return fullnameChanged(_that);
      case FullnameUnfocused() when fullnameUnfocused != null:
        return fullnameUnfocused(_that);
      case UsernameChanged() when usernameChanged != null:
        return usernameChanged(_that);
      case UsernameUnfocused() when usernameUnfocused != null:
        return usernameUnfocused(_that);
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled(_that);
      case Reset() when reset != null:
        return reset(_that);
      case CreateAccount() when createAccount != null:
        return createAccount(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? emailChanged,
    TResult Function()? emailUnfocused,
    TResult Function(String password)? passwordChanged,
    TResult Function()? passwordUnfocused,
    TResult Function(String fullname)? fullnameChanged,
    TResult Function()? fullnameUnfocused,
    TResult Function(String username)? usernameChanged,
    TResult Function()? usernameUnfocused,
    TResult Function()? passwordVisibilityToggled,
    TResult Function()? reset,
    TResult Function()? createAccount,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that.email);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused();
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that.password);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused();
      case FullnameChanged() when fullnameChanged != null:
        return fullnameChanged(_that.fullname);
      case FullnameUnfocused() when fullnameUnfocused != null:
        return fullnameUnfocused();
      case UsernameChanged() when usernameChanged != null:
        return usernameChanged(_that.username);
      case UsernameUnfocused() when usernameUnfocused != null:
        return usernameUnfocused();
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled();
      case Reset() when reset != null:
        return reset();
      case CreateAccount() when createAccount != null:
        return createAccount();
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) emailChanged,
    required TResult Function() emailUnfocused,
    required TResult Function(String password) passwordChanged,
    required TResult Function() passwordUnfocused,
    required TResult Function(String fullname) fullnameChanged,
    required TResult Function() fullnameUnfocused,
    required TResult Function(String username) usernameChanged,
    required TResult Function() usernameUnfocused,
    required TResult Function() passwordVisibilityToggled,
    required TResult Function() reset,
    required TResult Function() createAccount,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged():
        return emailChanged(_that.email);
      case EmailUnfocused():
        return emailUnfocused();
      case PasswordChanged():
        return passwordChanged(_that.password);
      case PasswordUnfocused():
        return passwordUnfocused();
      case FullnameChanged():
        return fullnameChanged(_that.fullname);
      case FullnameUnfocused():
        return fullnameUnfocused();
      case UsernameChanged():
        return usernameChanged(_that.username);
      case UsernameUnfocused():
        return usernameUnfocused();
      case PasswordVisibilityToggled():
        return passwordVisibilityToggled();
      case Reset():
        return reset();
      case CreateAccount():
        return createAccount();
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? emailChanged,
    TResult? Function()? emailUnfocused,
    TResult? Function(String password)? passwordChanged,
    TResult? Function()? passwordUnfocused,
    TResult? Function(String fullname)? fullnameChanged,
    TResult? Function()? fullnameUnfocused,
    TResult? Function(String username)? usernameChanged,
    TResult? Function()? usernameUnfocused,
    TResult? Function()? passwordVisibilityToggled,
    TResult? Function()? reset,
    TResult? Function()? createAccount,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that.email);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused();
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that.password);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused();
      case FullnameChanged() when fullnameChanged != null:
        return fullnameChanged(_that.fullname);
      case FullnameUnfocused() when fullnameUnfocused != null:
        return fullnameUnfocused();
      case UsernameChanged() when usernameChanged != null:
        return usernameChanged(_that.username);
      case UsernameUnfocused() when usernameUnfocused != null:
        return usernameUnfocused();
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled();
      case Reset() when reset != null:
        return reset();
      case CreateAccount() when createAccount != null:
        return createAccount();
      case _:
        return null;
    }
  }
}

/// @nodoc

class EmailChanged implements SignUpEvent {
  const EmailChanged({required this.email});

  final String email;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EmailChangedCopyWith<EmailChanged> get copyWith =>
      _$EmailChangedCopyWithImpl<EmailChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EmailChanged &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'SignUpEvent.emailChanged(email: $email)';
  }
}

/// @nodoc
abstract mixin class $EmailChangedCopyWith<$Res>
    implements $SignUpEventCopyWith<$Res> {
  factory $EmailChangedCopyWith(
          EmailChanged value, $Res Function(EmailChanged) _then) =
      _$EmailChangedCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$EmailChangedCopyWithImpl<$Res> implements $EmailChangedCopyWith<$Res> {
  _$EmailChangedCopyWithImpl(this._self, this._then);

  final EmailChanged _self;
  final $Res Function(EmailChanged) _then;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(EmailChanged(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class EmailUnfocused implements SignUpEvent {
  const EmailUnfocused();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is EmailUnfocused);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.emailUnfocused()';
  }
}

/// @nodoc

class PasswordChanged implements SignUpEvent {
  const PasswordChanged({required this.password});

  final String password;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PasswordChangedCopyWith<PasswordChanged> get copyWith =>
      _$PasswordChangedCopyWithImpl<PasswordChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PasswordChanged &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, password);

  @override
  String toString() {
    return 'SignUpEvent.passwordChanged(password: $password)';
  }
}

/// @nodoc
abstract mixin class $PasswordChangedCopyWith<$Res>
    implements $SignUpEventCopyWith<$Res> {
  factory $PasswordChangedCopyWith(
          PasswordChanged value, $Res Function(PasswordChanged) _then) =
      _$PasswordChangedCopyWithImpl;
  @useResult
  $Res call({String password});
}

/// @nodoc
class _$PasswordChangedCopyWithImpl<$Res>
    implements $PasswordChangedCopyWith<$Res> {
  _$PasswordChangedCopyWithImpl(this._self, this._then);

  final PasswordChanged _self;
  final $Res Function(PasswordChanged) _then;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? password = null,
  }) {
    return _then(PasswordChanged(
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class PasswordUnfocused implements SignUpEvent {
  const PasswordUnfocused();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PasswordUnfocused);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.passwordUnfocused()';
  }
}

/// @nodoc

class FullnameChanged implements SignUpEvent {
  const FullnameChanged({required this.fullname});

  final String fullname;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FullnameChangedCopyWith<FullnameChanged> get copyWith =>
      _$FullnameChangedCopyWithImpl<FullnameChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FullnameChanged &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fullname);

  @override
  String toString() {
    return 'SignUpEvent.fullnameChanged(fullname: $fullname)';
  }
}

/// @nodoc
abstract mixin class $FullnameChangedCopyWith<$Res>
    implements $SignUpEventCopyWith<$Res> {
  factory $FullnameChangedCopyWith(
          FullnameChanged value, $Res Function(FullnameChanged) _then) =
      _$FullnameChangedCopyWithImpl;
  @useResult
  $Res call({String fullname});
}

/// @nodoc
class _$FullnameChangedCopyWithImpl<$Res>
    implements $FullnameChangedCopyWith<$Res> {
  _$FullnameChangedCopyWithImpl(this._self, this._then);

  final FullnameChanged _self;
  final $Res Function(FullnameChanged) _then;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullname = null,
  }) {
    return _then(FullnameChanged(
      fullname: null == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class FullnameUnfocused implements SignUpEvent {
  const FullnameUnfocused();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is FullnameUnfocused);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.fullnameUnfocused()';
  }
}

/// @nodoc

class UsernameChanged implements SignUpEvent {
  const UsernameChanged({required this.username});

  final String username;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UsernameChangedCopyWith<UsernameChanged> get copyWith =>
      _$UsernameChangedCopyWithImpl<UsernameChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UsernameChanged &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @override
  int get hashCode => Object.hash(runtimeType, username);

  @override
  String toString() {
    return 'SignUpEvent.usernameChanged(username: $username)';
  }
}

/// @nodoc
abstract mixin class $UsernameChangedCopyWith<$Res>
    implements $SignUpEventCopyWith<$Res> {
  factory $UsernameChangedCopyWith(
          UsernameChanged value, $Res Function(UsernameChanged) _then) =
      _$UsernameChangedCopyWithImpl;
  @useResult
  $Res call({String username});
}

/// @nodoc
class _$UsernameChangedCopyWithImpl<$Res>
    implements $UsernameChangedCopyWith<$Res> {
  _$UsernameChangedCopyWithImpl(this._self, this._then);

  final UsernameChanged _self;
  final $Res Function(UsernameChanged) _then;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? username = null,
  }) {
    return _then(UsernameChanged(
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UsernameUnfocused implements SignUpEvent {
  const UsernameUnfocused();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is UsernameUnfocused);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.usernameUnfocused()';
  }
}

/// @nodoc

class PasswordVisibilityToggled implements SignUpEvent {
  const PasswordVisibilityToggled();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PasswordVisibilityToggled);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.passwordVisibilityToggled()';
  }
}

/// @nodoc

class Reset implements SignUpEvent {
  const Reset();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Reset);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.reset()';
  }
}

/// @nodoc

class CreateAccount implements SignUpEvent {
  const CreateAccount();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CreateAccount);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignUpEvent.createAccount()';
  }
}

// dart format on
