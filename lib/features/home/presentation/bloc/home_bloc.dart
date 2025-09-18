import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:zybo_test/features/home/domain/entities/banner.dart';
import 'package:zybo_test/features/home/domain/entities/product.dart';
import 'package:zybo_test/features/home/domain/usecases/add_remove_wishlist_use_case.dart';
import 'package:zybo_test/features/home/domain/usecases/get_banners_use_case.dart';
import 'package:zybo_test/features/home/domain/usecases/get_products_use_case.dart';
import 'package:zybo_test/features/home/domain/usecases/get_wishlist_products_use_case.dart';
import 'package:zybo_test/features/home/domain/usecases/search_products_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetBannersUseCase getBannersUseCase;
  final GetProductsUseCase getProductsUseCase;
  final AddRemoveWishlistUseCase addRemoveWishlistUseCase;
  final GetWishlistProductsUseCase getWishlistProductsUseCase;
  final SearchProductsUseCase searchProductsUseCase;

  HomeBloc({
    required this.getBannersUseCase,
    required this.getProductsUseCase,
    required this.addRemoveWishlistUseCase,
    required this.getWishlistProductsUseCase,
    required this.searchProductsUseCase,
  }) : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<AddRemoveWishlist>(_onAddRemoveWishlist);
    on<LoadWishlistProducts>(_onLoadWishlistProducts);
    on<SearchProducts>(_onSearchProducts);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onLoadHomeData(
      LoadHomeData event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final banners = await getBannersUseCase();
      final products = await getProductsUseCase();
      emit(HomeLoaded(banners: banners, products: products));
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Home error: ${e.toString()}');
      }
      emit(HomeError(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Home error: ${e.toString()}');
      }
      emit(HomeError(message: '$e Failed to load home data. Please try again.'));
    }
  }

  Future<void> _onAddRemoveWishlist(
      AddRemoveWishlist event, Emitter<HomeState> emit) async {
    if (state is! HomeLoaded) return;

    final currentState = state as HomeLoaded;
    final productId = event.productId;

    final updatedProducts = currentState.products.map((product) {
      if (product.id == productId) {
        return Product(
          id: product.id,
          inWishlist: !product.inWishlist,
          avgRating: product.avgRating,
          images: product.images,
          salePrice: product.salePrice,
          name: product.name,
          description: product.description,
          caption: product.caption,
          featuredImage: product.featuredImage,
          mrp: product.mrp,
          stock: product.stock,
          isActive: product.isActive,
          discount: product.discount,
          createdDate: product.createdDate,
          productType: product.productType,
          showingOrder: product.showingOrder,
          variationName: product.variationName,
          category: product.category,
          taxRate: product.taxRate,
        );
      }
      return product;
    }).toList();

    emit(currentState.copyWith(products: updatedProducts));

    try {
      await addRemoveWishlistUseCase(productId);
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Wishlist error: ${e.toString()}');
      }
      final revertedProducts = currentState.products.map((product) {
        if (product.id == productId) {
          return Product(
            id: product.id,
            inWishlist: !product.inWishlist,
            avgRating: product.avgRating,
            images: product.images,
            salePrice: product.salePrice,
            name: product.name,
            description: product.description,
            caption: product.caption,
            featuredImage: product.featuredImage,
            mrp: product.mrp,
            stock: product.stock,
            isActive: product.isActive,
            discount: product.discount,
            createdDate: product.createdDate,
            productType: product.productType,
            showingOrder: product.showingOrder,
            variationName: product.variationName,
            category: product.category,
            taxRate: product.taxRate,
          );
        }
        return product;
      }).toList();
      emit(currentState.copyWith(products: revertedProducts));
      emit(HomeError(message: e.toString().replaceAll('Exception: ', '')));
      emit(currentState.copyWith(products: revertedProducts));
    } catch (e) {
      if (kDebugMode) {
        log('catch Wishlist error: ${e.toString()}');
      }
      final revertedProducts = currentState.products.map((product) {
        if (product.id == productId) {
          return Product(
            id: product.id,
            inWishlist: !product.inWishlist,
            avgRating: product.avgRating,
            images: product.images,
            salePrice: product.salePrice,
            name: product.name,
            description: product.description,
            caption: product.caption,
            featuredImage: product.featuredImage,
            mrp: product.mrp,
            stock: product.stock,
            isActive: product.isActive,
            discount: product.discount,
            createdDate: product.createdDate,
            productType: product.productType,
            showingOrder: product.showingOrder,
            variationName: product.variationName,
            category: product.category,
            taxRate: product.taxRate,
          );
        }
        return product;
      }).toList();
      emit(currentState.copyWith(products: revertedProducts));
      emit(HomeError(message: '$e Failed to update wishlist. Please try again.'));
      emit(currentState.copyWith(products: revertedProducts));
    }
  }

  Future<void> _onLoadWishlistProducts(
      LoadWishlistProducts event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final wishlistProducts = await getWishlistProductsUseCase();
      emit(WishlistLoaded(wishlistProducts: wishlistProducts));
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Wishlist load error: ${e.toString()}');
      }
      emit(HomeError(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Wishlist load error: ${e.toString()}');
      }
      emit(HomeError(message: '$e Failed to load wishlist. Please try again.'));
    }
  }

  Future<void> _onSearchProducts(
      SearchProducts event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final products = await searchProductsUseCase(event.query);
      emit(HomeLoaded(banners: const [], products: products, searchQuery: event.query));
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Search error: ${e.toString()}');
      }
      emit(HomeError(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Search error: ${e.toString()}');
      }
      emit(HomeError(message: '$e Failed to search products. Please try again.'));
    }
  }

  Future<void> _onClearSearch(
      ClearSearch event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final banners = await getBannersUseCase();
      final products = await getProductsUseCase();
      emit(HomeLoaded(banners: banners, products: products, searchQuery: null));
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Exception Clear Search error: ${e.toString()}');
      }
      emit(HomeError(message: e.toString().replaceAll('Exception: ', '')));
    } catch (e) {
      if (kDebugMode) {
        log('catch Clear Search error: ${e.toString()}');
      }
      emit(HomeError(message: '$e Failed to clear search. Please try again.'));
    }
  }
}