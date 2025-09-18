import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../../../core/utils/constants.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {

 
  Future<UserModel> verifyOtp(String phoneNumber);
   Future<UserModel> registerUser(String phoneNumber, String firstName);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client});



  @override
  Future<UserModel> verifyOtp(String phoneNumber) async {
    final url = Uri.parse('${AppConstants.baseUrl}/verify/');
    final response = await client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'phone_number': phoneNumber}),
    );

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
      log("api success $jsonBody");
      return UserModel.fromJson(jsonBody, phoneNumber: phoneNumber);
    } else {
      final jsonBody = response.body.isNotEmpty ? jsonDecode(response.body) : null;
      final msg = (jsonBody is Map && jsonBody['detail'] != null)
          ? jsonBody['detail']
          : 'OTP verification failed';
      throw Exception(msg);
    }
  }


  @override
  Future<UserModel> registerUser(String phoneNumber, String firstName) async {
    final url = Uri.parse('${AppConstants.baseUrl}/login-register/');
    final response = await client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'phone_number': phoneNumber,
        'first_name': firstName,
      }),
    );

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
      log("Registration API success: $jsonBody");
      return UserModel.fromJson(jsonBody, phoneNumber: phoneNumber);
    } else {
      final jsonBody = response.body.isNotEmpty ? jsonDecode(response.body) : null;
      final msg = (jsonBody is Map && jsonBody['message'] != null)
          ? jsonBody['message']
          : 'Registration failed';
      throw Exception(msg);
    }
  }
}