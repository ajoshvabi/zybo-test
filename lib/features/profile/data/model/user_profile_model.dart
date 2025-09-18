import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.name,
    required super.phoneNumber,
  });

 factory UserProfileModel.fromJson(Map<String, dynamic> json) {
  return UserProfileModel(
    name: (json['name'] as String?) ?? 'undefined',
    phoneNumber: json['phone_number'] as String,
  );
}


  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone_number': phoneNumber,
    };
  }
}
