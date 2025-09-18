import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:zybo_test/core/utils/constants.dart';
import 'package:zybo_test/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:zybo_test/features/profile/data/model/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> getUserProfile();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final http.Client client;
  final AuthLocalDataSource localDataSource;

  ProfileRemoteDataSourceImpl({
    required this.client,
    required this.localDataSource,
  });

  @override
  Future<UserProfileModel> getUserProfile() async {
    final url = Uri.parse('${AppConstants.baseUrl}/user-data');
    final token = await localDataSource.getAccessToken();

    if (token == null) {
      throw Exception('Authentication token not found. Please log in.');
    }

    final response = await client.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
      return UserProfileModel.fromJson(jsonBody);
    } else {
      final jsonBody = response.body.isNotEmpty ? jsonDecode(response.body) : null;
      final msg = (jsonBody is Map && jsonBody['message'] != null)
          ? jsonBody['message']
          : 'Failed to load user profile';
      throw Exception(msg);
    }
  }
}
