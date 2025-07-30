import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../home/domain/models/product.dart';
import '../model/popular_product.dart';

class PopularProductRemoteDataSource {
  final FirebaseFirestore firestore;

  static const String productsCollectionName = 'popular_products';

  PopularProductRemoteDataSource(this.firestore);

  Future<List<ProductModel>> fetchProducts() async {
    try {
      final snapshot = await firestore.collection(productsCollectionName).get();

      return snapshot.docs.map((doc) {
        try {
          return ProductModel.fromFirestore(doc);
        } catch (e) {
          print('Error parsing product document ID: ${doc.id}, error: $e');
          return null;
        }
      }).whereType<ProductModel>().toList();
    } catch (e) {
      print('Error fetching popular products: $e');
      throw Exception('Failed to load popular products');
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      await firestore.collection(productsCollectionName).add(product.toJson());
      print('Product added successfully to popular_products collection');
    } catch (e) {
      print('Error adding product to popular_products: $e');
      throw Exception('Failed to add product to popular_products collection');
    }
  }
}

