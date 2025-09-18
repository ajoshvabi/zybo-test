import '../entities/product.dart';
import '../repositories/home_repository.dart';

class GetWishlistProductsUseCase {
  final HomeRepository repository;

  GetWishlistProductsUseCase(this.repository);

  Future<List<Product>> call() {
    return repository.getWishlistProducts();
  }
}