import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:zybo_test/core/services/navigation_service.dart';
import 'package:zybo_test/features/auth/domain/entities/user.dart';
import 'package:zybo_test/features/auth/domain/repositories/auth_repository.dart';
import 'package:zybo_test/features/auth/domain/usecases/register_use_case.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final NavigationService navService;
  final AuthRepository repository;
  final RegisterUseCase registerUseCase; 

  AuthBloc({required this.repository, required this.navService, required this.registerUseCase})
      : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested); 
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final phoneNumber = event.phoneNumber.trim();

      if (phoneNumber.isEmpty) {
        throw Exception('Phone number cannot be empty');
      }

      final user = await repository.login(phoneNumber);

      if (user.isRegistered) {
        if (user.token != null && user.token!.isNotEmpty) {
          await repository.cacheAccessToken(user.token!);
          emit(AuthAuthenticated(user: user));
          navService.pushAndRemoveAll('/home'); 
        } else {
          throw Exception('Authentication failed: Token not received.');
        }
      } else {
        emit(AuthInitial()); 
       final String otp = user.otp ??""; 
        navService.push('/otpVerification', arguments: {'phoneNumber': phoneNumber, 'otp': otp});
      }
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Login error: ${e.toString()}');
      }
      emit(AuthFailure(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Login error: ${e.toString()}');
      }
      emit(AuthFailure(message: '$e Login failed. Please try again.'));
    }
  }




   Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final user = await registerUseCase(event.phoneNumber, event.firstName);

      if (user.token != null && user.token!.isNotEmpty) {
        await repository.cacheAccessToken(user.token!);
        emit(AuthAuthenticated(user: user));
        navService.pushAndRemoveAll('/home');
      } else {
        throw Exception('Registration failed: Token not received.');
      }
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Registration error: ${e.toString()}');
      }
      emit(AuthFailure(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Registration error: ${e.toString()}');
      }
      emit(AuthFailure(message: '$e Registration failed. Please try again.'));
    }
  }
}