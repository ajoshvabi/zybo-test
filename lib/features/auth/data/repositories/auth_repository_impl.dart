import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl({required this.remote, required this.local}); 

  @override
  Future<User> login(String phoneNumber) async {
    final userModel = await remote.verifyOtp(phoneNumber);
    return userModel;
  }

  @override
  Future<void> cacheAccessToken(String token) {
    return local.cacheAccessToken(token);
  }

   @override
  Future<User> register(String phoneNumber, String firstName) async {
    final userModel = await remote.registerUser(phoneNumber, firstName);
    return userModel;
  }
}