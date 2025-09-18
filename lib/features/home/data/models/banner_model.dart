import '../../domain/entities/banner.dart';
import 'product_model.dart';

class BannerModel extends Banner {
  const BannerModel({
    required super.id,
    super.product,
    super.category,
    required super.name,
    required super.image,
    required super.showingOrder,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] as int,
      product: json['product'] != null
          ? ProductModel.fromJson(json['product'] as Map<String, dynamic>)
          : null,
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String,
      image: json['image'] as String,
      showingOrder: json['showing_order'] as int,
    );
  }
}

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.name,
    super.image,
    required super.isActive,
    super.showingOrder,
    required super.slug,
    required super.products,
    super.hexcode1,
    super.hexcode2,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] as String,
      image: json['image'] as String?,
      isActive: json['is_active'] as bool,
      showingOrder: json['showing_order'] as int?,
      slug: json['slug'] as String,
      products: (json['products'] as List<dynamic>)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      hexcode1: json['hexcode_1'] as String?,
      hexcode2: json['hexcode_2'] as String?,
    );
  }
}