part of 'profile_bloc.dart';

@freezed
abstract class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.profileRequested({String? userId}) = ProfileRequested;
  const factory ProfileEvent.profileUpdateRequested({
    String? fullname,
    String? username,
    String? bio,
    String? avatarUrl,
    String? coverUrl,
    String? email,
    String? gender,

  }) = ProfileUpdateRequested;
}