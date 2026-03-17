// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      id: json['id'] as String?,
      identity: json['identity'] as String?,
      fullname: json['fullname'] as String?,
      username: json['username'] as String?,
      userEmail: json['userEmail'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
      loginMethod: json['loginMethod'] as String?,
      device: json['device'] as String?,
      deviceToken: json['deviceToken'] as String?,
      followerCount: (json['followerCount'] as num?)?.toInt(),
      followingCount: (json['followingCount'] as num?)?.toInt(),
      totalPostLikesCount: (json['totalPostLikesCount'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      isFollowing: json['isFollowing'] as bool?,
      followStatus: (json['followStatus'] as num?)?.toInt(),
      newRegister: json['newRegister'] as bool?,
      token: json['token'] == null
          ? null
          : Token.fromJson(json['token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      'id': instance.id,
      'identity': instance.identity,
      'fullname': instance.fullname,
      'username': instance.username,
      'userEmail': instance.userEmail,
      'profilePhoto': instance.profilePhoto,
      'loginMethod': instance.loginMethod,
      'device': instance.device,
      'deviceToken': instance.deviceToken,
      'followerCount': instance.followerCount,
      'followingCount': instance.followingCount,
      'totalPostLikesCount': instance.totalPostLikesCount,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'isFollowing': instance.isFollowing,
      'followStatus': instance.followStatus,
      'newRegister': instance.newRegister,
      'token': instance.token,
    };
