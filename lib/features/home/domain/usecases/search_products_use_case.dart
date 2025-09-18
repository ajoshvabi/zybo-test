import '../entities/product.dart';
import '../repositories/home_repository.dart';

class SearchProductsUseCase {
  final HomeRepository repository;

  SearchProductsUseCase(this.repository);

  Future<List<Product>> call(String query) {
    return repository.searchProducts(query);
  }
}