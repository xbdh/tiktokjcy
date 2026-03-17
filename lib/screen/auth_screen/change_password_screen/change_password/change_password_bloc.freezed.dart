// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_password_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChangePasswordState {
  ChangePasswordSubmissionStatus get status;
  String get password;
  String get otp;
  bool get showPassword;
  String get passwordValidationMessage;
  String get otpValidationMessage;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChangePasswordStateCopyWith<ChangePasswordState> get copyWith =>
      _$ChangePasswordStateCopyWithImpl<ChangePasswordState>(
          this as ChangePasswordState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChangePasswordState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.passwordValidationMessage,
                    passwordValidationMessage) ||
                other.passwordValidationMessage == passwordValidationMessage) &&
            (identical(other.otpValidationMessage, otpValidationMessage) ||
                other.otpValidationMessage == otpValidationMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, password, otp,
      showPassword, passwordValidationMessage, otpValidationMessage);

  @override
  String toString() {
    return 'ChangePasswordState(status: $status, password: $password, otp: $otp, showPassword: $showPassword, passwordValidationMessage: $passwordValidationMessage, otpValidationMessage: $otpValidationMessage)';
  }
}

/// @nodoc
abstract mixin class $ChangePasswordStateCopyWith<$Res> {
  factory $ChangePasswordStateCopyWith(
          ChangePasswordState value, $Res Function(ChangePasswordState) _then) =
      _$ChangePasswordStateCopyWithImpl;
  @useResult
  $Res call(
      {ChangePasswordSubmissionStatus status,
      String password,
      String otp,
      bool showPassword,
      String passwordValidationMessage,
      String otpValidationMessage});
}

/// @nodoc
class _$ChangePasswordStateCopyWithImpl<$Res>
    implements $ChangePasswordStateCopyWith<$Res> {
  _$ChangePasswordStateCopyWithImpl(this._self, this._then);

  final ChangePasswordState _self;
  final $Res Function(ChangePasswordState) _then;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? password = null,
    Object? otp = null,
    Object? showPassword = null,
    Object? passwordValidationMessage = null,
    Object? otpValidationMessage = null,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as ChangePasswordSubmissionStatus,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showPassword: null == showPassword
          ? _self.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      passwordValidationMessage: null == passwordValidationMessage
          ? _self.passwordValidationMessage
          : passwordValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      otpValidationMessage: null == otpValidationMessage
          ? _self.otpValidationMessage
          : otpValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChangePasswordState].
extension ChangePasswordStatePatterns on ChangePasswordState {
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
    TResult Function(_ChangePasswordState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChangePasswordState() when $default != null:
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
    TResult Function(_ChangePasswordState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChangePasswordState():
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
    TResult? Function(_ChangePasswordState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChangePasswordState() when $default != null:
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
            ChangePasswordSubmissionStatus status,
            String password,
            String otp,
            bool showPassword,
            String passwordValidationMessage,
            String otpValidationMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChangePasswordState() when $default != null:
        return $default(
            _that.status,
            _that.password,
            _that.otp,
            _that.showPassword,
            _that.passwordValidationMessage,
            _that.otpValidationMessage);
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
            ChangePasswordSubmissionStatus status,
            String password,
            String otp,
            bool showPassword,
            String passwordValidationMessage,
            String otpValidationMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChangePasswordState():
        return $default(
            _that.status,
            _that.password,
            _that.otp,
            _that.showPassword,
            _that.passwordValidationMessage,
            _that.otpValidationMessage);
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
            ChangePasswordSubmissionStatus status,
            String password,
            String otp,
            bool showPassword,
            String passwordValidationMessage,
            String otpValidationMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChangePasswordState() when $default != null:
        return $default(
            _that.status,
            _that.password,
            _that.otp,
            _that.showPassword,
            _that.passwordValidationMessage,
            _that.otpValidationMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ChangePasswordState implements ChangePasswordState {
  const _ChangePasswordState(
      {required this.status,
      required this.password,
      required this.otp,
      required this.showPassword,
      required this.passwordValidationMessage,
      required this.otpValidationMessage});

  @override
  final ChangePasswordSubmissionStatus status;
  @override
  final String password;
  @override
  final String otp;
  @override
  final bool showPassword;
  @override
  final String passwordValidationMessage;
  @override
  final String otpValidationMessage;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChangePasswordStateCopyWith<_ChangePasswordState> get copyWith =>
      __$ChangePasswordStateCopyWithImpl<_ChangePasswordState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChangePasswordState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.passwordValidationMessage,
                    passwordValidationMessage) ||
                other.passwordValidationMessage == passwordValidationMessage) &&
            (identical(other.otpValidationMessage, otpValidationMessage) ||
                other.otpValidationMessage == otpValidationMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, password, otp,
      showPassword, passwordValidationMessage, otpValidationMessage);

  @override
  String toString() {
    return 'ChangePasswordState(status: $status, password: $password, otp: $otp, showPassword: $showPassword, passwordValidationMessage: $passwordValidationMessage, otpValidationMessage: $otpValidationMessage)';
  }
}

/// @nodoc
abstract mixin class _$ChangePasswordStateCopyWith<$Res>
    implements $ChangePasswordStateCopyWith<$Res> {
  factory _$ChangePasswordStateCopyWith(_ChangePasswordState value,
          $Res Function(_ChangePasswordState) _then) =
      __$ChangePasswordStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {ChangePasswordSubmissionStatus status,
      String password,
      String otp,
      bool showPassword,
      String passwordValidationMessage,
      String otpValidationMessage});
}

/// @nodoc
class __$ChangePasswordStateCopyWithImpl<$Res>
    implements _$ChangePasswordStateCopyWith<$Res> {
  __$ChangePasswordStateCopyWithImpl(this._self, this._then);

  final _ChangePasswordState _self;
  final $Res Function(_ChangePasswordState) _then;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? password = null,
    Object? otp = null,
    Object? showPassword = null,
    Object? passwordValidationMessage = null,
    Object? otpValidationMessage = null,
  }) {
    return _then(_ChangePasswordState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as ChangePasswordSubmissionStatus,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showPassword: null == showPassword
          ? _self.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      passwordValidationMessage: null == passwordValidationMessage
          ? _self.passwordValidationMessage
          : passwordValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
      otpValidationMessage: null == otpValidationMessage
          ? _self.otpValidationMessage
          : otpValidationMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ChangePasswordEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChangePasswordEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChangePasswordEvent()';
  }
}

/// @nodoc
class $ChangePasswordEventCopyWith<$Res> {
  $ChangePasswordEventCopyWith(
      ChangePasswordEvent _, $Res Function(ChangePasswordEvent) __);
}

/// Adds pattern-matching-related methods to [ChangePasswordEvent].
extension ChangePasswordEventPatterns on ChangePasswordEvent {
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
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(OtpUnfocused value)? otpUnfocused,
    TResult Function(PasswordUnfocused value)? passwordUnfocused,
    TResult Function(PasswordVisibilityToggled value)?
        passwordVisibilityToggled,
    TResult Function(Submitted value)? submitted,
    TResult Function(Reset value)? reset,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that);
      case OtpUnfocused() when otpUnfocused != null:
        return otpUnfocused(_that);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused(_that);
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled(_that);
      case Submitted() when submitted != null:
        return submitted(_that);
      case Reset() when reset != null:
        return reset(_that);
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
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(OtpUnfocused value) otpUnfocused,
    required TResult Function(PasswordUnfocused value) passwordUnfocused,
    required TResult Function(PasswordVisibilityToggled value)
        passwordVisibilityToggled,
    required TResult Function(Submitted value) submitted,
    required TResult Function(Reset value) reset,
  }) {
    final _that = this;
    switch (_that) {
      case PasswordChanged():
        return passwordChanged(_that);
      case OtpChanged():
        return otpChanged(_that);
      case OtpUnfocused():
        return otpUnfocused(_that);
      case PasswordUnfocused():
        return passwordUnfocused(_that);
      case PasswordVisibilityToggled():
        return passwordVisibilityToggled(_that);
      case Submitted():
        return submitted(_that);
      case Reset():
        return reset(_that);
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
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(OtpUnfocused value)? otpUnfocused,
    TResult? Function(PasswordUnfocused value)? passwordUnfocused,
    TResult? Function(PasswordVisibilityToggled value)?
        passwordVisibilityToggled,
    TResult? Function(Submitted value)? submitted,
    TResult? Function(Reset value)? reset,
  }) {
    final _that = this;
    switch (_that) {
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that);
      case OtpUnfocused() when otpUnfocused != null:
        return otpUnfocused(_that);
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused(_that);
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled(_that);
      case Submitted() when submitted != null:
        return submitted(_that);
      case Reset() when reset != null:
        return reset(_that);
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
    TResult Function(String password)? passwordChanged,
    TResult Function(String otp)? otpChanged,
    TResult Function()? otpUnfocused,
    TResult Function()? passwordUnfocused,
    TResult Function()? passwordVisibilityToggled,
    TResult Function(String email)? submitted,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that.password);
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that.otp);
      case OtpUnfocused() when otpUnfocused != null:
        return otpUnfocused();
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused();
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled();
      case Submitted() when submitted != null:
        return submitted(_that.email);
      case Reset() when reset != null:
        return reset();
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
    required TResult Function(String password) passwordChanged,
    required TResult Function(String otp) otpChanged,
    required TResult Function() otpUnfocused,
    required TResult Function() passwordUnfocused,
    required TResult Function() passwordVisibilityToggled,
    required TResult Function(String email) submitted,
    required TResult Function() reset,
  }) {
    final _that = this;
    switch (_that) {
      case PasswordChanged():
        return passwordChanged(_that.password);
      case OtpChanged():
        return otpChanged(_that.otp);
      case OtpUnfocused():
        return otpUnfocused();
      case PasswordUnfocused():
        return passwordUnfocused();
      case PasswordVisibilityToggled():
        return passwordVisibilityToggled();
      case Submitted():
        return submitted(_that.email);
      case Reset():
        return reset();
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
    TResult? Function(String password)? passwordChanged,
    TResult? Function(String otp)? otpChanged,
    TResult? Function()? otpUnfocused,
    TResult? Function()? passwordUnfocused,
    TResult? Function()? passwordVisibilityToggled,
    TResult? Function(String email)? submitted,
    TResult? Function()? reset,
  }) {
    final _that = this;
    switch (_that) {
      case PasswordChanged() when passwordChanged != null:
        return passwordChanged(_that.password);
      case OtpChanged() when otpChanged != null:
        return otpChanged(_that.otp);
      case OtpUnfocused() when otpUnfocused != null:
        return otpUnfocused();
      case PasswordUnfocused() when passwordUnfocused != null:
        return passwordUnfocused();
      case PasswordVisibilityToggled() when passwordVisibilityToggled != null:
        return passwordVisibilityToggled();
      case Submitted() when submitted != null:
        return submitted(_that.email);
      case Reset() when reset != null:
        return reset();
      case _:
        return null;
    }
  }
}

/// @nodoc

class PasswordChanged implements ChangePasswordEvent {
  const PasswordChanged({required this.password});

  final String password;

  /// Create a copy of ChangePasswordEvent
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
    return 'ChangePasswordEvent.passwordChanged(password: $password)';
  }
}

/// @nodoc
abstract mixin class $PasswordChangedCopyWith<$Res>
    implements $ChangePasswordEventCopyWith<$Res> {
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

  /// Create a copy of ChangePasswordEvent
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

class OtpChanged implements ChangePasswordEvent {
  const OtpChanged({required this.otp});

  final String otp;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OtpChangedCopyWith<OtpChanged> get copyWith =>
      _$OtpChangedCopyWithImpl<OtpChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OtpChanged &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otp);

  @override
  String toString() {
    return 'ChangePasswordEvent.otpChanged(otp: $otp)';
  }
}

/// @nodoc
abstract mixin class $OtpChangedCopyWith<$Res>
    implements $ChangePasswordEventCopyWith<$Res> {
  factory $OtpChangedCopyWith(
          OtpChanged value, $Res Function(OtpChanged) _then) =
      _$OtpChangedCopyWithImpl;
  @useResult
  $Res call({String otp});
}

/// @nodoc
class _$OtpChangedCopyWithImpl<$Res> implements $OtpChangedCopyWith<$Res> {
  _$OtpChangedCopyWithImpl(this._self, this._then);

  final OtpChanged _self;
  final $Res Function(OtpChanged) _then;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? otp = null,
  }) {
    return _then(OtpChanged(
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class OtpUnfocused implements ChangePasswordEvent {
  const OtpUnfocused();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OtpUnfocused);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChangePasswordEvent.otpUnfocused()';
  }
}

/// @nodoc

class PasswordUnfocused implements ChangePasswordEvent {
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
    return 'ChangePasswordEvent.passwordUnfocused()';
  }
}

/// @nodoc

class PasswordVisibilityToggled implements ChangePasswordEvent {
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
    return 'ChangePasswordEvent.passwordVisibilityToggled()';
  }
}

/// @nodoc

class Submitted implements ChangePasswordEvent {
  const Submitted({required this.email});

  final String email;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmittedCopyWith<Submitted> get copyWith =>
      _$SubmittedCopyWithImpl<Submitted>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Submitted &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'ChangePasswordEvent.submitted(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SubmittedCopyWith<$Res>
    implements $ChangePasswordEventCopyWith<$Res> {
  factory $SubmittedCopyWith(Submitted value, $Res Function(Submitted) _then) =
      _$SubmittedCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$SubmittedCopyWithImpl<$Res> implements $SubmittedCopyWith<$Res> {
  _$SubmittedCopyWithImpl(this._self, this._then);

  final Submitted _self;
  final $Res Function(Submitted) _then;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(Submitted(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Reset implements ChangePasswordEvent {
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
    return 'ChangePasswordEvent.reset()';
  }
}

// dart format on
