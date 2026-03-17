// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {
  String? get id;
  String? get identity; //bool? isDummy,
  String? get fullname;
  String? get username;
  String? get userEmail; //String? mobileCountryCode,
//String? userMobileNo,
  String? get profilePhoto;
  String? get loginMethod;
  String? get device;
  String? get deviceToken; // num? notifyPostLike,
// num? notifyPostComment,
// num? notifyFollow,
// num? notifyMention,
// num? notifyGiftReceived,
// num? notifyChat,
// int? isVerify,
// num? whoCanViewPost,
// num? showMyFollowing,
// num? receiveMessage,
// num? coinWallet,
// num? coinCollectedLifetime,
// num? coinGiftedLifetime,
// num? coinPurchasedLifeinttime,
// String? bio,
  int? get followerCount;
  int? get followingCount;
  int? get totalPostLikesCount; // num? isFreez,
// String? country,
// String? countryCode,
// String? region,
// String? regionName,
// String? city,
// num? lat,
// num? lon,
// String? timezone,
// String? appLastUsedAt,
// String? savedMusicIds,
// int? isModerator,
  String? get createdAt;
  String? get updatedAt; // String? appLanguage,
  bool? get isFollowing;
  int? get followStatus; // bool? isBlock,
  bool? get newRegister;
  Token? get token;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.identity, identity) ||
                other.identity == identity) &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.loginMethod, loginMethod) ||
                other.loginMethod == loginMethod) &&
            (identical(other.device, device) || other.device == device) &&
            (identical(other.deviceToken, deviceToken) ||
                other.deviceToken == deviceToken) &&
            (identical(other.followerCount, followerCount) ||
                other.followerCount == followerCount) &&
            (identical(other.followingCount, followingCount) ||
                other.followingCount == followingCount) &&
            (identical(other.totalPostLikesCount, totalPostLikesCount) ||
                other.totalPostLikesCount == totalPostLikesCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isFollowing, isFollowing) ||
                other.isFollowing == isFollowing) &&
            (identical(other.followStatus, followStatus) ||
                other.followStatus == followStatus) &&
            (identical(other.newRegister, newRegister) ||
                other.newRegister == newRegister) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      identity,
      fullname,
      username,
      userEmail,
      profilePhoto,
      loginMethod,
      device,
      deviceToken,
      followerCount,
      followingCount,
      totalPostLikesCount,
      createdAt,
      updatedAt,
      isFollowing,
      followStatus,
      newRegister,
      token);

  @override
  String toString() {
    return 'User(id: $id, identity: $identity, fullname: $fullname, username: $username, userEmail: $userEmail, profilePhoto: $profilePhoto, loginMethod: $loginMethod, device: $device, deviceToken: $deviceToken, followerCount: $followerCount, followingCount: $followingCount, totalPostLikesCount: $totalPostLikesCount, createdAt: $createdAt, updatedAt: $updatedAt, isFollowing: $isFollowing, followStatus: $followStatus, newRegister: $newRegister, token: $token)';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call(
      {String? id,
      String? identity,
      String? fullname,
      String? username,
      String? userEmail,
      String? profilePhoto,
      String? loginMethod,
      String? device,
      String? deviceToken,
      int? followerCount,
      int? followingCount,
      int? totalPostLikesCount,
      String? createdAt,
      String? updatedAt,
      bool? isFollowing,
      int? followStatus,
      bool? newRegister,
      Token? token});

  $TokenCopyWith<$Res>? get token;
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? identity = freezed,
    Object? fullname = freezed,
    Object? username = freezed,
    Object? userEmail = freezed,
    Object? profilePhoto = freezed,
    Object? loginMethod = freezed,
    Object? device = freezed,
    Object? deviceToken = freezed,
    Object? followerCount = freezed,
    Object? followingCount = freezed,
    Object? totalPostLikesCount = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isFollowing = freezed,
    Object? followStatus = freezed,
    Object? newRegister = freezed,
    Object? token = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      identity: freezed == identity
          ? _self.identity
          : identity // ignore: cast_nullable_to_non_nullable
              as String?,
      fullname: freezed == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      userEmail: freezed == userEmail
          ? _self.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePhoto: freezed == profilePhoto
          ? _self.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      loginMethod: freezed == loginMethod
          ? _self.loginMethod
          : loginMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      device: freezed == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceToken: freezed == deviceToken
          ? _self.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      followerCount: freezed == followerCount
          ? _self.followerCount
          : followerCount // ignore: cast_nullable_to_non_nullable
              as int?,
      followingCount: freezed == followingCount
          ? _self.followingCount
          : followingCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPostLikesCount: freezed == totalPostLikesCount
          ? _self.totalPostLikesCount
          : totalPostLikesCount // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      isFollowing: freezed == isFollowing
          ? _self.isFollowing
          : isFollowing // ignore: cast_nullable_to_non_nullable
              as bool?,
      followStatus: freezed == followStatus
          ? _self.followStatus
          : followStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      newRegister: freezed == newRegister
          ? _self.newRegister
          : newRegister // ignore: cast_nullable_to_non_nullable
              as bool?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as Token?,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenCopyWith<$Res>? get token {
    if (_self.token == null) {
      return null;
    }

    return $TokenCopyWith<$Res>(_self.token!, (value) {
      return _then(_self.copyWith(token: value));
    });
  }
}

/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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
    TResult Function(_User value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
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
    TResult Function(_User value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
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
    TResult? Function(_User value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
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
            String? id,
            String? identity,
            String? fullname,
            String? username,
            String? userEmail,
            String? profilePhoto,
            String? loginMethod,
            String? device,
            String? deviceToken,
            int? followerCount,
            int? followingCount,
            int? totalPostLikesCount,
            String? createdAt,
            String? updatedAt,
            bool? isFollowing,
            int? followStatus,
            bool? newRegister,
            Token? token)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(
            _that.id,
            _that.identity,
            _that.fullname,
            _that.username,
            _that.userEmail,
            _that.profilePhoto,
            _that.loginMethod,
            _that.device,
            _that.deviceToken,
            _that.followerCount,
            _that.followingCount,
            _that.totalPostLikesCount,
            _that.createdAt,
            _that.updatedAt,
            _that.isFollowing,
            _that.followStatus,
            _that.newRegister,
            _that.token);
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
            String? id,
            String? identity,
            String? fullname,
            String? username,
            String? userEmail,
            String? profilePhoto,
            String? loginMethod,
            String? device,
            String? deviceToken,
            int? followerCount,
            int? followingCount,
            int? totalPostLikesCount,
            String? createdAt,
            String? updatedAt,
            bool? isFollowing,
            int? followStatus,
            bool? newRegister,
            Token? token)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
        return $default(
            _that.id,
            _that.identity,
            _that.fullname,
            _that.username,
            _that.userEmail,
            _that.profilePhoto,
            _that.loginMethod,
            _that.device,
            _that.deviceToken,
            _that.followerCount,
            _that.followingCount,
            _that.totalPostLikesCount,
            _that.createdAt,
            _that.updatedAt,
            _that.isFollowing,
            _that.followStatus,
            _that.newRegister,
            _that.token);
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
            String? id,
            String? identity,
            String? fullname,
            String? username,
            String? userEmail,
            String? profilePhoto,
            String? loginMethod,
            String? device,
            String? deviceToken,
            int? followerCount,
            int? followingCount,
            int? totalPostLikesCount,
            String? createdAt,
            String? updatedAt,
            bool? isFollowing,
            int? followStatus,
            bool? newRegister,
            Token? token)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(
            _that.id,
            _that.identity,
            _that.fullname,
            _that.username,
            _that.userEmail,
            _that.profilePhoto,
            _that.loginMethod,
            _that.device,
            _that.deviceToken,
            _that.followerCount,
            _that.followingCount,
            _that.totalPostLikesCount,
            _that.createdAt,
            _that.updatedAt,
            _that.isFollowing,
            _that.followStatus,
            _that.newRegister,
            _that.token);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _User implements User {
  const _User(
      {this.id,
      this.identity,
      this.fullname,
      this.username,
      this.userEmail,
      this.profilePhoto,
      this.loginMethod,
      this.device,
      this.deviceToken,
      this.followerCount,
      this.followingCount,
      this.totalPostLikesCount,
      this.createdAt,
      this.updatedAt,
      this.isFollowing,
      this.followStatus,
      this.newRegister,
      this.token});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  @override
  final String? id;
  @override
  final String? identity;
//bool? isDummy,
  @override
  final String? fullname;
  @override
  final String? username;
  @override
  final String? userEmail;
//String? mobileCountryCode,
//String? userMobileNo,
  @override
  final String? profilePhoto;
  @override
  final String? loginMethod;
  @override
  final String? device;
  @override
  final String? deviceToken;
// num? notifyPostLike,
// num? notifyPostComment,
// num? notifyFollow,
// num? notifyMention,
// num? notifyGiftReceived,
// num? notifyChat,
// int? isVerify,
// num? whoCanViewPost,
// num? showMyFollowing,
// num? receiveMessage,
// num? coinWallet,
// num? coinCollectedLifetime,
// num? coinGiftedLifetime,
// num? coinPurchasedLifeinttime,
// String? bio,
  @override
  final int? followerCount;
  @override
  final int? followingCount;
  @override
  final int? totalPostLikesCount;
// num? isFreez,
// String? country,
// String? countryCode,
// String? region,
// String? regionName,
// String? city,
// num? lat,
// num? lon,
// String? timezone,
// String? appLastUsedAt,
// String? savedMusicIds,
// int? isModerator,
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
// String? appLanguage,
  @override
  final bool? isFollowing;
  @override
  final int? followStatus;
// bool? isBlock,
  @override
  final bool? newRegister;
  @override
  final Token? token;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCopyWith<_User> get copyWith =>
      __$UserCopyWithImpl<_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.identity, identity) ||
                other.identity == identity) &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.loginMethod, loginMethod) ||
                other.loginMethod == loginMethod) &&
            (identical(other.device, device) || other.device == device) &&
            (identical(other.deviceToken, deviceToken) ||
                other.deviceToken == deviceToken) &&
            (identical(other.followerCount, followerCount) ||
                other.followerCount == followerCount) &&
            (identical(other.followingCount, followingCount) ||
                other.followingCount == followingCount) &&
            (identical(other.totalPostLikesCount, totalPostLikesCount) ||
                other.totalPostLikesCount == totalPostLikesCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isFollowing, isFollowing) ||
                other.isFollowing == isFollowing) &&
            (identical(other.followStatus, followStatus) ||
                other.followStatus == followStatus) &&
            (identical(other.newRegister, newRegister) ||
                other.newRegister == newRegister) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      identity,
      fullname,
      username,
      userEmail,
      profilePhoto,
      loginMethod,
      device,
      deviceToken,
      followerCount,
      followingCount,
      totalPostLikesCount,
      createdAt,
      updatedAt,
      isFollowing,
      followStatus,
      newRegister,
      token);

  @override
  String toString() {
    return 'User(id: $id, identity: $identity, fullname: $fullname, username: $username, userEmail: $userEmail, profilePhoto: $profilePhoto, loginMethod: $loginMethod, device: $device, deviceToken: $deviceToken, followerCount: $followerCount, followingCount: $followingCount, totalPostLikesCount: $totalPostLikesCount, createdAt: $createdAt, updatedAt: $updatedAt, isFollowing: $isFollowing, followStatus: $followStatus, newRegister: $newRegister, token: $token)';
  }
}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) =
      __$UserCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? id,
      String? identity,
      String? fullname,
      String? username,
      String? userEmail,
      String? profilePhoto,
      String? loginMethod,
      String? device,
      String? deviceToken,
      int? followerCount,
      int? followingCount,
      int? totalPostLikesCount,
      String? createdAt,
      String? updatedAt,
      bool? isFollowing,
      int? followStatus,
      bool? newRegister,
      Token? token});

  @override
  $TokenCopyWith<$Res>? get token;
}

/// @nodoc
class __$UserCopyWithImpl<$Res> implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? identity = freezed,
    Object? fullname = freezed,
    Object? username = freezed,
    Object? userEmail = freezed,
    Object? profilePhoto = freezed,
    Object? loginMethod = freezed,
    Object? device = freezed,
    Object? deviceToken = freezed,
    Object? followerCount = freezed,
    Object? followingCount = freezed,
    Object? totalPostLikesCount = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isFollowing = freezed,
    Object? followStatus = freezed,
    Object? newRegister = freezed,
    Object? token = freezed,
  }) {
    return _then(_User(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      identity: freezed == identity
          ? _self.identity
          : identity // ignore: cast_nullable_to_non_nullable
              as String?,
      fullname: freezed == fullname
          ? _self.fullname
          : fullname // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      userEmail: freezed == userEmail
          ? _self.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePhoto: freezed == profilePhoto
          ? _self.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      loginMethod: freezed == loginMethod
          ? _self.loginMethod
          : loginMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      device: freezed == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceToken: freezed == deviceToken
          ? _self.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      followerCount: freezed == followerCount
          ? _self.followerCount
          : followerCount // ignore: cast_nullable_to_non_nullable
              as int?,
      followingCount: freezed == followingCount
          ? _self.followingCount
          : followingCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPostLikesCount: freezed == totalPostLikesCount
          ? _self.totalPostLikesCount
          : totalPostLikesCount // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      isFollowing: freezed == isFollowing
          ? _self.isFollowing
          : isFollowing // ignore: cast_nullable_to_non_nullable
              as bool?,
      followStatus: freezed == followStatus
          ? _self.followStatus
          : followStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      newRegister: freezed == newRegister
          ? _self.newRegister
          : newRegister // ignore: cast_nullable_to_non_nullable
              as bool?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as Token?,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenCopyWith<$Res>? get token {
    if (_self.token == null) {
      return null;
    }

    return $TokenCopyWith<$Res>(_self.token!, (value) {
      return _then(_self.copyWith(token: value));
    });
  }
}

// dart format on
