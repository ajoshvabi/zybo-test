// lib/features/home/domain/entities/banner.dart
import 'package:equatable/equatable.dart';
import 'product.dart'; // Assuming Product entity is defined

class Banner extends Equatable {
  final int id;
  final Product? product;
  final Category? category;
  final String name;
  final String image;
  final int showingOrder;

  const Banner({
    required this.id,
    this.product,
    this.category,
    required this.name,
    required this.image,
    required this.showingOrder,
  });

  @override
  List<Object?> get props => [id, product, category, name, image, showingOrder];
}

class Category extends Equatable {
  final int id;
  final String name;
  final String? image;
  final bool isActive;
  final int? showingOrder;
  final String slug;
  final List<Product> products;
  final String? hexcode1;
  final String? hexcode2;

  const Category({
    required this.id,
    required this.name,
    this.image,
    required this.isActive,
    this.showingOrder,
    required this.slug,
    required this.products,
    this.hexcode1,
    this.hexcode2,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        image,
        isActive,
        showingOrder,
        slug,
        products,
        hexcode1,
        hexcode2
      ];
}