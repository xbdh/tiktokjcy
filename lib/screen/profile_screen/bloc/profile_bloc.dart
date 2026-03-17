import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/model/user_model/user.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc(
    {
      required UserService userService,
    }
  ) : _userService = userService,
  super(ProfileState.initial()) {

    on<ProfileRequested>(_onProfileRequested);
    on<ProfileUpdateRequested>(_onProfileUpdateRequested);
  }
  final UserService _userService;

    // Handle profile request event

   Future<void> _onProfileRequested(ProfileRequested event, Emitter<ProfileState> emit) async {
      // Handle profile request logic here
      emit(state.copyWith(status: UserProfileStatus.initial));

      try {
        final user = await _userService.fetchUserDetails(event.userId, null);
        emit(state.copyWith(status: UserProfileStatus.userUpdated, user: user));
      } catch (e) {
        emit(state.copyWith(status: UserProfileStatus.userUpdateFailed));
      }
    }
    void _onProfileUpdateRequested(ProfileUpdateRequested event, Emitter<ProfileState> emit) {
      // Handle profile update logic here
      // For example, update user profile and emit the new state
      // emit(state.copyWith(status: UserProfileStatus.userUpdated, user: updatedUser));
    }
}
