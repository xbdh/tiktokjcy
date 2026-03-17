// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logInUserReq.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LogInUserReq {
  String get fullname;
  String get identity;
  String get deviceToken;
  LoginMethod get loginMethod;
  String get device;

  /// Create a copy of LogInUserReq
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LogInUserReqCopyWith<LogInUserReq> get copyWith =>
      _$LogInUserReqCopyWithImpl<LogInUserReq>(
          this as LogInUserReq, _$identity);

  /// Serializes this LogInUserReq to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LogInUserReq &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.identity, identity) ||
                other.identity == identity) &&
            (identical(other.deviceToken, deviceToken) ||
                other.deviceToken == deviceToken) &&
            (identical(other.loginMethod, loginMethod) ||
                other.loginMethod == loginMethod) &&
            (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, fullname, identity, deviceToken, loginMethod, device);

  @override
  String toString() {
    return 'LogInUserReq(fullname: $fullname, identity: $identity, deviceToken: $deviceToken, loginMethod: $loginMethod, device: $device)';
  }
}

/// @nodoc
abstract mixin class $LogInUserReqCopyWith<$Res> {
  factory $LogInUserReqCopyWith(
          LogInUserReq value, $Res Function(LogInUserReq) _then) =
      _$LogInUserReqCopyWithImpl;
  @useResult
  $Res call(
      {String fullname,
      String identity,
      String deviceToken,
      LoginMethod loginMethod,
      String device});
}

/// @nodoc
class _$LogInUserReqCopyWithImpl<$Res> implements $LogInUserReqCopyWith<$Res> {
  _$LogInUserReqCopyWithImpl(this._self, this._then);

  final LogInUserReq _self;
  final $Res Function(LogInUserReq) _then;

  /// Create a copy of LogInUserReq
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullname = null,
    Object? identity = null,
    Object? deviceToken = null,
    Object? loginMethod = null,
    Object? device = null,
  }) {
    return _then(_self.copyWith(
      fullname: null == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String,
      identity: null == identity
          ? _self.identity
          : identity // ignore: cast_nullable_to_non_nullable
              as String,
      deviceToken: null == deviceToken
          ? _self.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String,
      loginMethod: null == loginMethod
          ? _self.loginMethod
          : loginMethod // ignore: cast_nullable_to_non_nullable
              as LoginMethod,
      device: null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [LogInUserReq].
extension LogInUserReqPatterns on LogInUserReq {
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
    TResult Function(_LogInUserReq value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LogInUserReq() when $default != null:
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
    TResult Function(_LogInUserReq value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogInUserReq():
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
    TResult? Function(_LogInUserReq value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogInUserReq() when $default != null:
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
    TResult Function(String fullname, String identity, String deviceToken,
            LoginMethod loginMethod, String device)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LogInUserReq() when $default != null:
        return $default(_that.fullname, _that.identity, _that.deviceToken,
            _that.loginMethod, _that.device);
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
    TResult Function(String fullname, String identity, String deviceToken,
            LoginMethod loginMethod, String device)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogInUserReq():
        return $default(_that.fullname, _that.identity, _that.deviceToken,
            _that.loginMethod, _that.device);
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
    TResult? Function(String fullname, String identity, String deviceToken,
            LoginMethod loginMethod, String device)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogInUserReq() when $default != null:
        return $default(_that.fullname, _that.identity, _that.deviceToken,
            _that.loginMethod, _that.device);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LogInUserReq implements LogInUserReq {
  const _LogInUserReq(
      {required this.fullname,
      required this.identity,
      required this.deviceToken,
      required this.loginMethod,
      required this.device});
  factory _LogInUserReq.fromJson(Map<String, dynamic> json) =>
      _$LogInUserReqFromJson(json);

  @override
  final String fullname;
  @override
  final String identity;
  @override
  final String deviceToken;
  @override
  final LoginMethod loginMethod;
  @override
  final String device;

  /// Create a copy of LogInUserReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LogInUserReqCopyWith<_LogInUserReq> get copyWith =>
      __$LogInUserReqCopyWithImpl<_LogInUserReq>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LogInUserReqToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LogInUserReq &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.identity, identity) ||
                other.identity == identity) &&
            (identical(other.deviceToken, deviceToken) ||
                other.deviceToken == deviceToken) &&
            (identical(other.loginMethod, loginMethod) ||
                other.loginMethod == loginMethod) &&
            (identical(other.device, device) || other.device == device));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, fullname, identity, deviceToken, loginMethod, device);

  @override
  String toString() {
    return 'LogInUserReq(fullname: $fullname, identity: $identity, deviceToken: $deviceToken, loginMethod: $loginMethod, device: $device)';
  }
}

/// @nodoc
abstract mixin class _$LogInUserReqCopyWith<$Res>
    implements $LogInUserReqCopyWith<$Res> {
  factory _$LogInUserReqCopyWith(
          _LogInUserReq value, $Res Function(_LogInUserReq) _then) =
      __$LogInUserReqCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String fullname,
      String identity,
      String deviceToken,
      LoginMethod loginMethod,
      String device});
}

/// @nodoc
class __$LogInUserReqCopyWithImpl<$Res>
    implements _$LogInUserReqCopyWith<$Res> {
  __$LogInUserReqCopyWithImpl(this._self, this._then);

  final _LogInUserReq _self;
  final $Res Function(_LogInUserReq) _then;

  /// Create a copy of LogInUserReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullname = null,
    Object? identity = null,
    Object? deviceToken = null,
    Object? loginMethod = null,
    Object? device = null,
  }) {
    return _then(_LogInUserReq(
      fullname: null == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String,
      identity: null == identity
          ? _self.identity
          : identity // ignore: cast_nullable_to_non_nullable
              as String,
      deviceToken: null == deviceToken
          ? _self.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String,
      loginMethod: null == loginMethod
          ? _self.loginMethod
          : loginMethod // ignore: cast_nullable_to_non_nullable
              as LoginMethod,
      device: null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
