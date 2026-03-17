import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';

part 'edit_profile_event.dart';
part 'edit_profile_state.dart';
part 'edit_profile_bloc.freezed.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  EditProfileBloc(
    {
      required UserService userService,
    }
  ) : userService = userService,
   super(Initial()) {
    on<ProfileUpdatedRequest>(onProfileUpdatedRequest);
  }

  final UserService userService;
  void onProfileUpdatedRequest(ProfileUpdatedRequest event, Emitter<EditProfileState> emit) async {
    emit(Processing());
    await userService.updateUserDetails(
      profilePhoto: event.profilePhoto,
      userName: event.username,
      fullname: event.fullname,
      bio: event.bio,
    );
     emit(Success());
    // Future.delayed(Duration(seconds: 2), () {
     
    // });
  }
}
