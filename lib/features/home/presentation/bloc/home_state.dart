part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Banner> banners;
  final List<Product> products;
  final String? searchQuery;

  const HomeLoaded({required this.banners, required this.products, this.searchQuery});

  @override
  List<Object> get props => [banners, products, searchQuery ?? ''];

  HomeLoaded copyWith({
    List<Banner>? banners,
    List<Product>? products,
    String? searchQuery,
  }) {
    return HomeLoaded(
      banners: banners ?? this.banners,
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class WishlistLoaded extends HomeState {
  final List<Product> wishlistProducts;

  const WishlistLoaded({required this.wishlistProducts});

  @override
  List<Object> get props => [wishlistProducts];
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object> get props => [message];
}