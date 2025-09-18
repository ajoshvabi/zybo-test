// lib/features/home/data/datasources/home_remote_data_source.dart
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../../../core/utils/constants.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../models/banner_model.dart';
import '../models/product_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<BannerModel>> getBanners();
  Future<List<ProductModel>> getProducts();
  Future<String> addRemoveWishlist(int productId);
  Future<List<ProductModel>> getWishlistProducts();
  Future<List<ProductModel>> searchProducts(String query);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final http.Client client;
  final AuthLocalDataSource localDataSource;

  HomeRemoteDataSourceImpl({
    required this.client,
    required this.localDataSource,
  }); 

  @override
  Future<List<BannerModel>> getBanners() async {
    final url = Uri.parse('${AppConstants.baseUrl}/banners/');
    final response = await client.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((json) => BannerModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load banners: ${response.statusCode}');
    }
  }

  @override
  Future<List<ProductModel>> getProducts() async {
    final url = Uri.parse('${AppConstants.baseUrl}/products/');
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
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  @override
  Future<String> addRemoveWishlist(int productId) async {
    final url = Uri.parse('${AppConstants.baseUrl}/add-remove-wishlist/');
    final token = await localDataSource.getAccessToken();

    if (token == null) {
      throw Exception('Authentication token not found. Please log in.');
    }

    final response = await client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'product_id': productId}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
      log(jsonBody.toString());
      log(productId.toString());
      return jsonBody['message'] as String;
    } else {
      final jsonBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;
      final msg = (jsonBody is Map && jsonBody['message'] != null)
          ? jsonBody['message']
          : 'Failed to update wishlist';
      throw Exception(msg);
    }
  }

  @override
  Future<List<ProductModel>> getWishlistProducts() async {
    final url = Uri.parse('${AppConstants.baseUrl}/wishlist/');
    final token = await localDataSource.getAccessToken();

    if (token == null) {
      throw Exception('Authentication token not found. Please log in.');
    }

    final response = await client.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
        //  'Authorization':
        // 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzU5NDI5ODM3LCJpYXQiOjE3NTgxMzM4MzcsImp0aSI6ImQ0ZTk1MTUyN2U2YjQyMGY4ZDhlZTZmMWRjMDViZTNjIiwidXNlcl9pZCI6InRhMDA1MCJ9._ozK_jgzL6g6S77mPe43TKE1hP3U2kOp7wmMzu-Lm3w', // Add authentication token
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception(
        'Failed to load wishlist products: ${response.statusCode}',
      );
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    final url = Uri.parse('${AppConstants.baseUrl}/search/?query=$query');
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
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to search products: ${response.statusCode}');
    }
  }
}
