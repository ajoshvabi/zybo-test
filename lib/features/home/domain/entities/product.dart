// lib/features/home/domain/entities/product.dart
import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final bool inWishlist;
  final double avgRating;
  final List<String> images;
  final double salePrice;
  final String name;
  final String description;
  final String caption;
  final String featuredImage;
  final double mrp;
  final int stock;
  final bool isActive;
  final String discount;
  final DateTime createdDate;
  final String productType;
  final int? showingOrder;
  final String variationName;
  final int category;
  final int taxRate;

  const Product({
    required this.id,
    required this.inWishlist,
    required this.avgRating,
    required this.images,
    required this.salePrice,
    required this.name,
    required this.description,
    required this.caption,
    required this.featuredImage,
    required this.mrp,
    required this.stock,
    required this.isActive,
    required this.discount,
    required this.createdDate,
    required this.productType,
    this.showingOrder,
    required this.variationName,
    required this.category,
    required this.taxRate,
  });

  @override
  List<Object?> get props => [
        id,
        inWishlist,
        avgRating,
        images,
        salePrice,
        name,
        description,
        caption,
        featuredImage,
        mrp,
        stock,
        isActive,
        discount,
        createdDate,
        productType,
        showingOrder,
        variationName,
        category,
        taxRate,
      ];
}