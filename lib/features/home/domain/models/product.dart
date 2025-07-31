import 'package:equatable/equatable.dart'; // لو هتستخدم equatable للمقارنة بين الـ Objects

class Product extends Equatable {
  final String id;
  final String title;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewsCount;
  final bool isFavorite;
  final String category;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.rating,
    this.reviewsCount = 0,
    this.isFavorite = false,
    this.category = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'imageUrls': [imageUrl], // Consistent with Firestore format
      'rating': rating,
      'reviewsCount': reviewsCount,
      'isFavorite': isFavorite,
      'categoryId': category,
    };
  }

  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    final imageList = data['imageUrls'] as List<dynamic>?;

    return Product(
      id: id,
      title: data['title']?.toString() ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: (imageList != null && imageList.isNotEmpty)
          ? imageList.first.toString()
          : '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: data['reviewsCount'] ?? 0,
      isFavorite: data['isFavorite'] ?? false,
      category: data['categoryId']?.toString() ?? '',
    );
  }

  Product copyWith({
    String? id,
    String? title,
    double? price,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    bool? isFavorite,
    String? category,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      isFavorite: isFavorite ?? this.isFavorite,
      category: category ?? this.category,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    price,
    imageUrl,
    rating,
    reviewsCount,
    isFavorite,
    category,
  ];
}
