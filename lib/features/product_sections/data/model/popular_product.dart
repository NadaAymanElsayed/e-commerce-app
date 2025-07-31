import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../home/domain/models/product.dart';

class ProductModel extends Product {
  final bool isBestForYou;
  final String description;
  final int stock;
  final String brand;

  const ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.imageUrl,
    required super.rating,
    required super.reviewsCount,
    required super.isFavorite,
    required super.category,
    required this.isBestForYou,
    required this.description,
    required this.stock,
    required this.brand,
  });

  factory ProductModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final List<dynamic>? imageUrls = data['imageUrls'] is List ? data['imageUrls'] as List<dynamic> : null;
    final String imageUrl = (imageUrls != null && imageUrls.isNotEmpty)
        ? imageUrls.first.toString()
        : '';

    return ProductModel(
      id: doc.id,
      title: data['title']?.toString() ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: imageUrl,
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: data['reviewsCount'] ?? 0,
      isFavorite: data['isFavorite'] ?? false,
      category: data['categoryId']?.toString() ?? '',
      isBestForYou: data['isBestForYou'] ?? false,
      description: data['description']?.toString() ?? '',
      stock: data['stock'] ?? 0,
      brand: data['brandId']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'imageUrls': [imageUrl],
      'rating': rating,
      'reviewsCount': reviewsCount,
      'isFavorite': isFavorite,
      'categoryId': category,
      'isBestForYou': isBestForYou,
      'description': description,
      'stock': stock,
      'brandId': brand,
    };
  }
  ProductModel copyWith({
    String? id,
    String? title,
    double? price,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    bool? isFavorite,
    String? category,
    bool? isBestForYou,
    String? description,
    int? stock,
    String? brand,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      isFavorite: isFavorite ?? this.isFavorite,
      category: category ?? this.category,
      isBestForYou: isBestForYou ?? this.isBestForYou,
      description: description ?? this.description,
      stock: stock ?? this.stock,
      brand: brand ?? this.brand,
    );
  }

}


