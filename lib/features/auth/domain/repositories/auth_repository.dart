import '../../domain/entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String phoneNumber);
  Future<void> cacheAccessToken(String token);
  Future<User> register(String phoneNumber, String firstName);
}
