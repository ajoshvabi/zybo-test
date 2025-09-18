// lib/features/home/data/repositories/home_repository_impl.dart
import '../../domain/entities/banner.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Banner>> getBanners() async {
    return await remoteDataSource.getBanners();
  }

  @override
  Future<List<Product>> getProducts() async {
    return await remoteDataSource.getProducts();
  }

  @override
  Future<String> addRemoveWishlist(int productId) async {
    return await remoteDataSource.addRemoveWishlist(productId);
  }


    @override
  Future<List<Product>> getWishlistProducts() async {
    return await remoteDataSource.getWishlistProducts();
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    return await remoteDataSource.searchProducts(query);
  }
}
