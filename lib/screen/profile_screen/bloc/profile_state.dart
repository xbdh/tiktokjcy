part of 'profile_bloc.dart';

@JsonEnum()
enum UserProfileStatus {
  @JsonValue('initial')
  initial,
  @JsonValue('userUpdated')
  userUpdated,
  @JsonValue('userUpdateFailed')
  userUpdateFailed,
}

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    required UserProfileStatus status,
    required User? user,
    // required List<User> followings,
    // required List<User> followers,
    // required int postsCount,
  }) = _ProfileState;

  factory ProfileState.initial() => ProfileState(
    status: UserProfileStatus.initial,
    user: null,
    // followings: [],
    // followers: [],
    // postsCount: 0,
  );
 //fromJson
  //factory ProfileState.fromJson(Map<String, dynamic> json) => _$ProfileStateFromJson(json);

  // Initial state

}

  

