import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.inWishlist,
    required super.avgRating,
    required super.images,
    required super.salePrice,
    required super.name,
    required super.description,
    required super.caption,
    required super.featuredImage,
    required super.mrp,
    required super.stock,
    required super.isActive,
    required super.discount,
    required super.createdDate,
    required super.productType,
    super.showingOrder,
    required super.variationName,
    required super.category,
    required super.taxRate,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      inWishlist: json['in_wishlist'] as bool,
      avgRating: (json['avg_rating'] as num).toDouble(),
      images: (json['images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      salePrice: (json['sale_price'] as num).toDouble(),
      name: json['name'] as String,
      description: json['description'] as String,
      caption: json['caption'] as String,
      featuredImage: json['featured_image'] as String,
      mrp: (json['mrp'] as num).toDouble(),
      stock: json['stock'] as int,
      isActive: json['is_active'] as bool,
      discount: json['discount'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      productType: json['product_type'] as String,
      showingOrder: json['showing_order'] as int?,
      variationName: json['variation_name'] as String,
      category: json['category'] as int,
      taxRate: json['tax_rate'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'in_wishlist': inWishlist,
      'avg_rating': avgRating,
      'images': images,
      'sale_price': salePrice,
      'name': name,
      'description': description,
      'caption': caption,
      'featured_image': featuredImage,
      'mrp': mrp,
      'stock': stock,
      'is_active': isActive,
      'discount': discount,
      'created_date': createdDate.toIso8601String(),
      'product_type': productType,
      'showing_order': showingOrder,
      'variation_name': variationName,
      'category': category,
      'tax_rate': taxRate,
    };
  }
}