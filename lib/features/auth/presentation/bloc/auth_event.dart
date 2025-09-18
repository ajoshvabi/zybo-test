part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String phoneNumber;

  LoginRequested({required this.phoneNumber});

  @override
  List<Object?> get props => [phoneNumber];
}

class RegisterRequested extends AuthEvent {
  final String phoneNumber;
  final String firstName;

  RegisterRequested({required this.phoneNumber, required this.firstName});

  @override
  List<Object?> get props => [phoneNumber, firstName];
}