part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadHomeData extends HomeEvent {}

class AddRemoveWishlist extends HomeEvent {
  final int productId;

  const AddRemoveWishlist({required this.productId});

  @override
  List<Object> get props => [productId];
}

class LoadWishlistProducts extends HomeEvent {} 

class SearchProducts extends HomeEvent {
  final String query;

  const SearchProducts({required this.query});

  @override
  List<Object> get props => [query];
}

class ClearSearch extends HomeEvent {}