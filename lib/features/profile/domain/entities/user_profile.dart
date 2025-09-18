import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String name;
  final String phoneNumber;

  const UserProfile({
    required this.name,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [name, phoneNumber];
}
