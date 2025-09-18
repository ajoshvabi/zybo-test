// lib/features/home/domain/repositories/home_repository.dart
import '../entities/banner.dart';
import '../entities/product.dart';

abstract class HomeRepository {
  Future<List<Banner>> getBanners();
  Future<List<Product>> getProducts();
  Future<String> addRemoveWishlist(int productId);
  Future<List<Product>> getWishlistProducts();
  Future<List<Product>> searchProducts(String query); 
}
