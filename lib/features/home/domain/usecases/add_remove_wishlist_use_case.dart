import '../repositories/home_repository.dart';

class AddRemoveWishlistUseCase {
  final HomeRepository repository;

  AddRemoveWishlistUseCase(this.repository);

  Future<String> call(int productId) {
    return repository.addRemoveWishlist(productId);
  }
}
