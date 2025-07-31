import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../home/domain/models/product.dart';
import '../model/popular_product.dart';

class BuyAgainProductRemoteDataSource {
  final FirebaseFirestore firestore;

  static const String productsCollectionName = 'buy_again';

  BuyAgainProductRemoteDataSource(this.firestore);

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
      print('Error fetching buy again products: $e');
      throw Exception('Failed to load buy again products');
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      await firestore.collection(productsCollectionName).add(product.toJson());
      print('Product added successfully to buy_again collection');
    } catch (e) {
      print('Error adding product to buy_again: $e');
      throw Exception('Failed to add product to buy_again collection');
    }
  }
}
