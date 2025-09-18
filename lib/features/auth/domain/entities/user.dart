class User {
  final String? token;
  final String? email;
  final String? phoneNumber;
  final String? otp;
  final bool isRegistered;

  User({this.token, this.email, this.phoneNumber, required this.isRegistered,required this.otp});
}