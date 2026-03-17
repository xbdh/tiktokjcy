part of 'edit_profile_bloc.dart';

@freezed
class EditProfileState with _$EditProfileState {
  const factory EditProfileState.initial() = Initial;
  // processing state
  const factory EditProfileState.processing() = Processing;
  // success state
  const factory EditProfileState.success() = Success;
  // failure state
  const factory EditProfileState.failure(String message) = Failure;
}
