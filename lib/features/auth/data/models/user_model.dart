
import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({required super.token, super.email, super.phoneNumber, required super.isRegistered, required super.otp});

  factory UserModel.fromJson(Map<String, dynamic> json, {String? phoneNumber}) {
    final Map<String, dynamic>? tokenMap = json['token'] as Map<String, dynamic>?;
    final String? accessToken = tokenMap?['access'] as String?;
    final bool isUserRegistered = json['user'] as bool? ?? false;
    final String? otp = json['otp'] as String? ?? "";

    return UserModel(
      otp:otp,
      token: accessToken,
      phoneNumber: phoneNumber,
      isRegistered: isUserRegistered,
    );
  }
}