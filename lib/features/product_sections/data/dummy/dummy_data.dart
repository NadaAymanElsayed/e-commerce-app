import '../model/popular_product.dart';

final List<ProductModel> dummyPopularProducts = [
  ProductModel(
    id: '1',
    title: 'Popular Headphones',
    price: 99.99,
    imageUrl: 'https://www.rollingstone.com/wp-content/uploads/2023/03/sony-wh1000xm5.jpg?w=1500&h=1054&crop=1',
    rating: 4.5,
    reviewsCount: 200,
    isFavorite: false,
    category: 'cat_popular',
    isBestForYou: false,
    description: 'https://www.rollingstone.com/wp-content/uploads/2023/03/sony-wh1000xm5.jpg?w=1500&h=1054&crop=1',
    stock: 25,
    brand: 'brand_001',
  ),
];

final List<ProductModel> dummyBuyAgainProducts = [
  ProductModel(
    id: '2',
    title: 'Buy Again Watch',
    price: 199.99,
    imageUrl: 'https://via.placeholder.com/150',
    rating: 4.3,
    reviewsCount: 110,
    isFavorite: false,
    category: 'cat_buyagain',
    isBestForYou: false,
    description: 'Stylish smart watch with heart rate monitor and long battery life.',
    stock: 10,
    brand: 'brand_002',
  ),
];

final List<ProductModel> dummyBestForYouProducts = [
  ProductModel(
    id: '3',
    title: 'Smartphone Pro',
    price: 499.99,
    imageUrl: 'https://via.placeholder.com/150',
    rating: 4.8,
    reviewsCount: 300,
    isFavorite: true,
    category: 'cat_best',
    isBestForYou: true,
    description: 'Latest generation smartphone with fast performance and great camera.',
    stock: 50,
    brand: 'brand_003',
  ),
];

