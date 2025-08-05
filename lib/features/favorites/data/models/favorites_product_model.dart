class FavoritesProductModel {
  final String id;
  final String title;
  final double price;
  final String imageUrls;
  final double rating;
  final int reviewsCount;
  final bool isFavorite;

  FavoritesProductModel( {
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrls,
    required this.rating,
    required this.reviewsCount,
    required this.isFavorite,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'price': price,
      'image': imageUrls,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'isFavorite': isFavorite,
    };
  }

  factory FavoritesProductModel.fromFirestore(Map<String, dynamic> data, String id) {
    final imageList = data['imageUrls'] as List<dynamic>?;
    return FavoritesProductModel(
      id: id,
      title: data['title'] ?? '',
      price: (data['price'] as num).toDouble(),
      imageUrls: (imageList != null && imageList.isNotEmpty)
          ? imageList.first as String
          : '',
      rating: (data['rating'] as num).toDouble(),
      reviewsCount: data['reviewsCount'] ?? 0,
      isFavorite: data['isFavorite'] ?? false,
    );
  }

  FavoritesProductModel copyWith({
    String? id,
    String? title,
    double? price,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    bool? isFavorite,
  }) {
    return FavoritesProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrls: imageUrl ?? this.imageUrls,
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
    imageUrls,
    rating,
    reviewsCount,
    isFavorite,
  ];
}
