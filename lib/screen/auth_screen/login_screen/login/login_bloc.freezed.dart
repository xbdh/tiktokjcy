// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginState {
//required String fullname,
  String get email;
  String get password;
  LogInSubmissionStatus get submissionStatus;
  String get emailValidationMessage;
  String get passwordValidationMessage;
  bool get showPassword;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginStateCopyWith<LoginState> get copyWith =>
      _$LoginStateCopyWithImpl<LoginState>(this as LoginState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginState &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.emailValidationMessage, emailValidationMessage) ||
                other.emailValidationMessage == emailValidationMessage) &&
            (identical(other.passwordValidationMessage,
                    passwordValidationMessage) ||
                other.passwordValidationMessage == passwordValidationMessage) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      email,
      password,
      submissionStatus,
      emailValidationMessage,
      passwordValidationMessage,
      showPassword);

  @override
  String toString() {
    return 'LoginState(email: $email, password: $password, submissionStatus: $submissionStatus, emailValidationMessage: $emailValidationMessage, passwordValidationMessage: $passwordValidationMessage, showPassword: $showPassword)';
  }
}

/// @nodoc
abstract mixin class $LoginStateCopyWith<$Res> {
  factory $LoginStateCopyWith(
          LoginState value, $Res Function(LoginState) _then) =
      _$LoginStateCopyWithImpl;
  @useResult
  $Res call(
      {String email,
      String password,
      LogInSubmissionStatus submissionStatus,
      String emailValidationMessage,
      String passwordValidationMessage,
      bool showPassword});
}

/// @nodoc
class _$LoginStateCopyWithImpl<$Res> implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._self, this._then);

  final LoginState _self;
  final $Res Function(LoginState) _then;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? submissionStatus = null,
    Object? emailValidationMessage = null,
    Object? passwordValidationMessage = null,
    Object? showPassword = null,
  }) {
    return _then(_self.copyWith(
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
              as LogInSubmissionStatus,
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
    ));
  }
}

/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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
    TResult Function(_LoginState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoginState() when $default != null:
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
    TResult Function(_LoginState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginState():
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
    TResult? Function(_LoginState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginState() when $default != null:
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
            String email,
            String password,
            LogInSubmissionStatus submissionStatus,
            String emailValidationMessage,
            String passwordValidationMessage,
            bool showPassword)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoginState() when $default != null:
        return $default(
            _that.email,
            _that.password,
            _that.submissionStatus,
            _that.emailValidationMessage,
            _that.passwordValidationMessage,
            _that.showPassword);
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
            String email,
            String password,
            LogInSubmissionStatus submissionStatus,
            String emailValidationMessage,
            String passwordValidationMessage,
            bool showPassword)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginState():
        return $default(
            _that.email,
            _that.password,
            _that.submissionStatus,
            _that.emailValidationMessage,
            _that.passwordValidationMessage,
            _that.showPassword);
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
            String email,
            String password,
            LogInSubmissionStatus submissionStatus,
            String emailValidationMessage,
            String passwordValidationMessage,
            bool showPassword)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LoginState() when $default != null:
        return $default(
            _that.email,
            _that.password,
            _that.submissionStatus,
            _that.emailValidationMessage,
            _that.passwordValidationMessage,
            _that.showPassword);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LoginState implements LoginState {
  const _LoginState(
      {required this.email,
      required this.password,
      required this.submissionStatus,
      required this.emailValidationMessage,
      required this.passwordValidationMessage,
      required this.showPassword});

//required String fullname,
  @override
  final String email;
  @override
  final String password;
  @override
  final LogInSubmissionStatus submissionStatus;
  @override
  final String emailValidationMessage;
  @override
  final String passwordValidationMessage;
  @override
  final bool showPassword;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoginStateCopyWith<_LoginState> get copyWith =>
      __$LoginStateCopyWithImpl<_LoginState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoginState &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.submissionStatus, submissionStatus) ||
                other.submissionStatus == submissionStatus) &&
            (identical(other.emailValidationMessage, emailValidationMessage) ||
                other.emailValidationMessage == emailValidationMessage) &&
            (identical(other.passwordValidationMessage,
                    passwordValidationMessage) ||
                other.passwordValidationMessage == passwordValidationMessage) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      email,
      password,
      submissionStatus,
      emailValidationMessage,
      passwordValidationMessage,
      showPassword);

  @override
  String toString() {
    return 'LoginState(email: $email, password: $password, submissionStatus: $submissionStatus, emailValidationMessage: $emailValidationMessage, passwordValidationMessage: $passwordValidationMessage, showPassword: $showPassword)';
  }
}

/// @nodoc
abstract mixin class _$LoginStateCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$LoginStateCopyWith(
          _LoginState value, $Res Function(_LoginState) _then) =
      __$LoginStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String email,
      String password,
      LogInSubmissionStatus submissionStatus,
      String emailValidationMessage,
      String passwordValidationMessage,
      bool showPassword});
}

/// @nodoc
class __$LoginStateCopyWithImpl<$Res> implements _$LoginStateCopyWith<$Res> {
  __$LoginStateCopyWithImpl(this._self, this._then);

  final _LoginState _self;
  final $Res Function(_LoginState) _then;

  /// Create a copy of LoginState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? submissionStatus = null,
    Object? emailValidationMessage = null,
    Object? passwordValidationMessage = null,
    Object? showPassword = null,
  }) {
    return _then(_LoginState(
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
              as LogInSubmissionStatus,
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
    ));
  }
}

/// @nodoc
mixin _$LoginEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginEvent()';
  }
}

/// @nodoc
class $LoginEventCopyWith<$Res> {
  $LoginEventCopyWith(LoginEvent _, $Res Function(LoginEvent) __);
}

/// Adds pattern-matching-related methods to [LoginEvent].
extension LoginEventPatterns on LoginEvent {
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
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailUnfocused value)? emailUnfocused,
    TResult Function(PasswordUnfocused value)? passwordUnfocused,
    TResult Function(PasswordVisibilityToggled value)?
        passwordVisibilityToggled,
    TResult Function(Reset value)? reset,
    TResult Function(Login value)? login,
    TResult Function(LoginGoogle value)? loginGoogle,
    TResult Function(LoginApple value)? loginApple,
    TResult Function(LoginGithub value)? loginGithub,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that);
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused(_that);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused(_that);
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled(_that);
      case Reset() when reset != null:
        return reset(_that);
      case Login() when login != null:
        return login(_that);
      case LoginGoogle() when loginGoogle != null:
        return loginGoogle(_that);
      case LoginApple() when loginApple != null:
        return loginApple(_that);
      case LoginGithub() when loginGithub != null:
        return loginGithub(_that);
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
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailUnfocused value) emailUnfocused,
    required TResult Function(PasswordUnfocused value) passwordUnfocused,
    required TResult Function(PasswordVisibilityToggled value)
        passwordVisibilityToggled,
    required TResult Function(Reset value) reset,
    required TResult Function(Login value) login,
    required TResult Function(LoginGoogle value) loginGoogle,
    required TResult Function(LoginApple value) loginApple,
    required TResult Function(LoginGithub value) loginGithub,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged():
        return emailChanged(_that);
      case PasswordChanged():
        return passwordChanged(_that);
      case EmailUnfocused():
        return emailUnfocused(_that);
      case PasswordUnfocused():
        return passwordUnfocused(_that);
      case PasswordVisibilityToggled():
        return passwordVisibilityToggled(_that);
      case Reset():
        return reset(_that);
      case Login():
        return login(_that);
      case LoginGoogle():
        return loginGoogle(_that);
      case LoginApple():
        return loginApple(_that);
      case LoginGithub():
        return loginGithub(_that);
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
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailUnfocused value)? emailUnfocused,
    TResult? Function(PasswordUnfocused value)? passwordUnfocused,
    TResult? Function(PasswordVisibilityToggled value)?
        passwordVisibilityToggled,
    TResult? Function(Reset value)? reset,
    TResult? Function(Login value)? login,
    TResult? Function(LoginGoogle value)? loginGoogle,
    TResult? Function(LoginApple value)? loginApple,
    TResult? Function(LoginGithub value)? loginGithub,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that);
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused(_that);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused(_that);
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled(_that);
      case Reset() when reset != null:
        return reset(_that);
      case Login() when login != null:
        return login(_that);
      case LoginGoogle() when loginGoogle != null:
        return loginGoogle(_that);
      case LoginApple() when loginApple != null:
        return loginApple(_that);
      case LoginGithub() when loginGithub != null:
        return loginGithub(_that);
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
    TResult Function(String password)? passwordChanged,
    TResult Function()? emailUnfocused,
    TResult Function()? passwordUnfocused,
    TResult Function()? passwordVisibilityToggled,
    TResult Function()? reset,
    TResult Function()? login,
    TResult Function()? loginGoogle,
    TResult Function()? loginApple,
    TResult Function()? loginGithub,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that.email);
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that.password);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused();
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused();
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled();
      case Reset() when reset != null:
        return reset();
      case Login() when login != null:
        return login();
      case LoginGoogle() when loginGoogle != null:
        return loginGoogle();
      case LoginApple() when loginApple != null:
        return loginApple();
      case LoginGithub() when loginGithub != null:
        return loginGithub();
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
    required TResult Function(String password) passwordChanged,
    required TResult Function() emailUnfocused,
    required TResult Function() passwordUnfocused,
    required TResult Function() passwordVisibilityToggled,
    required TResult Function() reset,
    required TResult Function() login,
    required TResult Function() loginGoogle,
    required TResult Function() loginApple,
    required TResult Function() loginGithub,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged():
        return emailChanged(_that.email);
      case PasswordChanged():
        return passwordChanged(_that.password);
      case EmailUnfocused():
        return emailUnfocused();
      case PasswordUnfocused():
        return passwordUnfocused();
      case PasswordVisibilityToggled():
        return passwordVisibilityToggled();
      case Reset():
        return reset();
      case Login():
        return login();
      case LoginGoogle():
        return loginGoogle();
      case LoginApple():
        return loginApple();
      case LoginGithub():
        return loginGithub();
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
    TResult? Function(String password)? passwordChanged,
    TResult? Function()? emailUnfocused,
    TResult? Function()? passwordUnfocused,
    TResult? Function()? passwordVisibilityToggled,
    TResult? Function()? reset,
    TResult? Function()? login,
    TResult? Function()? loginGoogle,
    TResult? Function()? loginApple,
    TResult? Function()? loginGithub,
  }) {
    final _that = this;
    switch (_that) {
      case EmailChanged() when emailChanged != null:
        return emailChanged(_that.email);
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that.password);
      case EmailUnfocused() when emailUnfocused != null:
        return emailUnfocused();
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused();
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled();
      case Reset() when reset != null:
        return reset();
      case Login() when login != null:
        return login();
      case LoginGoogle() when loginGoogle != null:
        return loginGoogle();
      case LoginApple() when loginApple != null:
        return loginApple();
      case LoginGithub() when loginGithub != null:
        return loginGithub();
      case _:
        return null;
    }
  }
}

/// @nodoc

class EmailChanged implements LoginEvent {
  const EmailChanged({required this.email});

  final String email;

  /// Create a copy of LoginEvent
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
    return 'LoginEvent.emailChanged(email: $email)';
  }
}

/// @nodoc
abstract mixin class $EmailChangedCopyWith<$Res>
    implements $LoginEventCopyWith<$Res> {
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

  /// Create a copy of LoginEvent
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

class PasswordChanged implements LoginEvent {
  const PasswordChanged({required this.password});

  final String password;

  /// Create a copy of LoginEvent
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
    return 'LoginEvent.passwordChanged(password: $password)';
  }
}

/// @nodoc
abstract mixin class $PasswordChangedCopyWith<$Res>
    implements $LoginEventCopyWith<$Res> {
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

  /// Create a copy of LoginEvent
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

class EmailUnfocused implements LoginEvent {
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
    return 'LoginEvent.emailUnfocused()';
  }
}

/// @nodoc

class PasswordUnfocused implements LoginEvent {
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
    return 'LoginEvent.passwordUnfocused()';
  }
}

/// @nodoc

class PasswordVisibilityToggled implements LoginEvent {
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
    return 'LoginEvent.passwordVisibilityToggled()';
  }
}

/// @nodoc

class Reset implements LoginEvent {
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
    return 'LoginEvent.reset()';
  }
}

/// @nodoc

class Login implements LoginEvent {
  const Login();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Login);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginEvent.login()';
  }
}

/// @nodoc

class LoginGoogle implements LoginEvent {
  const LoginGoogle();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginGoogle);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginEvent.loginGoogle()';
  }
}

/// @nodoc

class LoginApple implements LoginEvent {
  const LoginApple();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginApple);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginEvent.loginApple()';
  }
}

/// @nodoc

class LoginGithub implements LoginEvent {
  const LoginGithub();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoginGithub);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LoginEvent.loginGithub()';
  }
}

// dart format on
