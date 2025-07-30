

import '../../data/model/popular_product.dart';

final Future<List<ProductModel>> Function() dummyPopularUseCase = () async {
  await Future.delayed(Duration(milliseconds: 500));
  return [
    ProductModel(
      id: 'p1',
      title: 'Dummy Popular Product 1',
      price: 99.99,
      imageUrl: 'https://www.rollingstone.com/wp-content/uploads/2023/03/sony-wh1000xm5.jpg?w=1500&h=1054&crop=1',
      rating: 4.2,
      reviewsCount: 120,
      isFavorite: false,
      category: 'popular',
      isBestForYou: false,
      description: 'This is a dummy popular product.',
      stock: 15,
      brand: 'BrandA',
    ),
    ProductModel(
      id: 'p2',
      title: 'Dummy Popular Product 2',
      price: 129.99,
      imageUrl: 'https://www.rollingstone.com/wp-content/uploads/2023/03/sony-wh1000xm5.jpg?w=1500&h=1054&crop=1',
      rating: 4.5,
      reviewsCount: 80,
      isFavorite: false,
      category: 'popular',
      isBestForYou: false,
      description: 'Another dummy popular product.',
      stock: 10,
      brand: 'BrandB',
    ),
  ];
};

final Future<List<ProductModel>> Function() dummyBuyAgainUseCase = () async {
  await Future.delayed(Duration(milliseconds: 500));
  return [
    ProductModel(
      id: 'b1',
      title: 'Dummy Buy Again Product 1',
      price: 49.99,
      imageUrl: 'https://via.placeholder.com/150',
      rating: 3.8,
      reviewsCount: 60,
      isFavorite: false,
      category: 'buy_again',
      isBestForYou: false,
      description: 'Dummy product you bought before.',
      stock: 20,
      brand: 'BrandC',
    ),
    ProductModel(
      id: 'b2',
      title: 'Dummy Buy Again Product 2',
      price: 59.99,
      imageUrl: 'https://via.placeholder.com/150',
      rating: 4.1,
      reviewsCount: 75,
      isFavorite: false,
      category: 'buy_again',
      isBestForYou: false,
      description: 'Another dummy buy again product.',
      stock: 25,
      brand: 'BrandD',
    ),
  ];
};

final Future<List<ProductModel>> Function() dummyBestForYouUseCase = () async {
  await Future.delayed(Duration(milliseconds: 500));
  return [
    ProductModel(
      id: 'bf1',
      title: 'Dummy Best For You Product 1',
      price: 75.00,
      imageUrl: 'https://via.placeholder.com/150',
      rating: 4.0,
      reviewsCount: 95,
      isFavorite: false,
      category: 'best_for_you',
      isBestForYou: true,
      description: 'Great for your needs.',
      stock: 30,
      brand: 'BrandE',
    ),
    ProductModel(
      id: 'bf2',
      title: 'Dummy Best For You Product 2',
      price: 85.50,
      imageUrl: 'https://via.placeholder.com/150',
      rating: 4.4,
      reviewsCount: 110,
      isFavorite: false,
      category: 'best_for_you',
      isBestForYou: true,
      description: 'Another best-for-you product.',
      stock: 18,
      brand: 'BrandF',
    ),
  ];
};

