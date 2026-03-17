// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fetchUserDetailsReq.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FetchUserDetailsReq {
  String get userId;

  /// Create a copy of FetchUserDetailsReq
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FetchUserDetailsReqCopyWith<FetchUserDetailsReq> get copyWith =>
      _$FetchUserDetailsReqCopyWithImpl<FetchUserDetailsReq>(
          this as FetchUserDetailsReq, _$identity);

  /// Serializes this FetchUserDetailsReq to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FetchUserDetailsReq &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId);

  @override
  String toString() {
    return 'FetchUserDetailsReq(userId: $userId)';
  }
}

/// @nodoc
abstract mixin class $FetchUserDetailsReqCopyWith<$Res> {
  factory $FetchUserDetailsReqCopyWith(
          FetchUserDetailsReq value, $Res Function(FetchUserDetailsReq) _then) =
      _$FetchUserDetailsReqCopyWithImpl;
  @useResult
  $Res call({String userId});
}

/// @nodoc
class _$FetchUserDetailsReqCopyWithImpl<$Res>
    implements $FetchUserDetailsReqCopyWith<$Res> {
  _$FetchUserDetailsReqCopyWithImpl(this._self, this._then);

  final FetchUserDetailsReq _self;
  final $Res Function(FetchUserDetailsReq) _then;

  /// Create a copy of FetchUserDetailsReq
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [FetchUserDetailsReq].
extension FetchUserDetailsReqPatterns on FetchUserDetailsReq {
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
    TResult Function(_FetchUserDetailsReq value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FetchUserDetailsReq() when $default != null:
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
    TResult Function(_FetchUserDetailsReq value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FetchUserDetailsReq():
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
    TResult? Function(_FetchUserDetailsReq value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FetchUserDetailsReq() when $default != null:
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
    TResult Function(String userId)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FetchUserDetailsReq() when $default != null:
        return $default(_that.userId);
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
    TResult Function(String userId) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FetchUserDetailsReq():
        return $default(_that.userId);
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
    TResult? Function(String userId)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FetchUserDetailsReq() when $default != null:
        return $default(_that.userId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FetchUserDetailsReq implements FetchUserDetailsReq {
  const _FetchUserDetailsReq({required this.userId});
  factory _FetchUserDetailsReq.fromJson(Map<String, dynamic> json) =>
      _$FetchUserDetailsReqFromJson(json);

  @override
  final String userId;

  /// Create a copy of FetchUserDetailsReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FetchUserDetailsReqCopyWith<_FetchUserDetailsReq> get copyWith =>
      __$FetchUserDetailsReqCopyWithImpl<_FetchUserDetailsReq>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FetchUserDetailsReqToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FetchUserDetailsReq &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId);

  @override
  String toString() {
    return 'FetchUserDetailsReq(userId: $userId)';
  }
}

/// @nodoc
abstract mixin class _$FetchUserDetailsReqCopyWith<$Res>
    implements $FetchUserDetailsReqCopyWith<$Res> {
  factory _$FetchUserDetailsReqCopyWith(_FetchUserDetailsReq value,
          $Res Function(_FetchUserDetailsReq) _then) =
      __$FetchUserDetailsReqCopyWithImpl;
  @override
  @useResult
  $Res call({String userId});
}

/// @nodoc
class __$FetchUserDetailsReqCopyWithImpl<$Res>
    implements _$FetchUserDetailsReqCopyWith<$Res> {
  __$FetchUserDetailsReqCopyWithImpl(this._self, this._then);

  final _FetchUserDetailsReq _self;
  final $Res Function(_FetchUserDetailsReq) _then;

  /// Create a copy of FetchUserDetailsReq
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
  }) {
    return _then(_FetchUserDetailsReq(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
