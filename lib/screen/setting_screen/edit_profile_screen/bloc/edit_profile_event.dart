part of 'edit_profile_bloc.dart';

@freezed
abstract class EditProfileEvent with _$EditProfileEvent {
  const factory EditProfileEvent.profileUpdatedRequest({
    File? profilePhoto,
    String? username,
    String? fullname,
    String? bio,
  }) = ProfileUpdatedRequest;
}