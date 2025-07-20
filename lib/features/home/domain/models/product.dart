import 'package:equatable/equatable.dart'; // لو هتستخدم equatable للمقارنة بين الـ Objects

class Product extends Equatable {
  final int id;
  final String title;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewsCount;
  final bool isFavorite;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.rating,
    this.reviewsCount = 0,
    this.isFavorite = false,
  });
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'price': price,
      'image': imageUrl,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'isFavorite': isFavorite,
    };
  }

  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    return Product(
      id: id.hashCode,
      title: data['title'] as String,
      price: (data['price'] as num).toDouble(),
      imageUrl: data['image'] as String,
      rating: (data['rating'] as num).toDouble(),
      reviewsCount: data['reviewsCount'] as int,
      isFavorite: data['isFavorite'] ?? false,
    );
  }
  Product copyWith({
    int? id,
    String? title,
    double? price,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    bool? isFavorite,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      isFavorite: isFavorite ?? this.isFavorite,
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
  ];
}
