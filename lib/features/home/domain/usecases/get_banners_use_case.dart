import '../entities/banner.dart';
import '../repositories/home_repository.dart';

class GetBannersUseCase {
  final HomeRepository repository;

  GetBannersUseCase(this.repository);

  Future<List<Banner>> call() {
    return repository.getBanners();
  }
}