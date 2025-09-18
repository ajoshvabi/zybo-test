import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:zybo_test/features/profile/domain/entities/user_profile.dart';
import 'package:zybo_test/features/profile/domain/usecases/get_user_profile_use_case.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserProfileUseCase getUserProfileUseCase;

  ProfileBloc({required this.getUserProfileUseCase}) : super(ProfileInitial()) {
    on<LoadUserProfile>(_onLoadUserProfile);
  }

  Future<void> _onLoadUserProfile(
      LoadUserProfile event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final userProfile = await getUserProfileUseCase();
      emit(ProfileLoaded(userProfile: userProfile));
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Profile error: ${e.toString()}');
      }
      emit(ProfileError(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Profile error: ${e.toString()}');
      }
      emit(ProfileError(message: '$e Failed to load profile data. Please try again.'));
    }
  }
}
