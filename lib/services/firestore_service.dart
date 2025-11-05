import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vendor.dart';
import '../models/product.dart';
import '../models/order.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Vendors
  Stream<List<Vendor>> getVendors() {
    return _firestore
        .collection('vendors')
        .where('isActive', isEqualTo: true)
        .orderBy('name')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Vendor.fromFirestore(doc)).toList());
  }
  
  Future<Vendor?> getVendor(String vendorId) async {
    final doc = await _firestore.collection('vendors').doc(vendorId).get();
    if (doc.exists) {
      return Vendor.fromFirestore(doc);
    }
    return null;
  }
  
  Future<void> updateVendor(String vendorId, Map<String, dynamic> data) async {
    await _firestore.collection('vendors').doc(vendorId).update(data);
  }
  
  // Products
  Stream<List<Product>> getVendorProducts(String vendorId) {
    return _firestore
        .collection('products')
        .where('vendorId', isEqualTo: vendorId)
        .where('isAvailable', isEqualTo: true)
        .orderBy('name')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList());
  }
  
  Future<void> addProduct(Product product) async {
    await _firestore.collection('products').add(product.toMap());
  }
  
  Future<void> updateProduct(String productId, Map<String, dynamic> data) async {
    await _firestore.collection('products').doc(productId).update(data);
  }
  
  Future<void> deleteProduct(String productId) async {
    await _firestore.collection('products').doc(productId).update({
      'isAvailable': false,
    });
  }
  
  // Orders
  Future<String> createOrder(FoodOrder order) async {
    final docRef = await _firestore.collection('orders').add(order.toMap());
    return docRef.id;
  }
  
  Stream<List<FoodOrder>> getCustomerOrders(String customerId) {
    return _firestore
        .collection('orders')
        .where('customerId', isEqualTo: customerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => FoodOrder.fromFirestore(doc)).toList());
  }
  
  Stream<List<FoodOrder>> getVendorOrders(String vendorId) {
    return _firestore
        .collection('orders')
        .where('vendorId', isEqualTo: vendorId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => FoodOrder.fromFirestore(doc)).toList());
  }
  
  Future<void> updateOrderStatus(String orderId, String status) async {
    await _firestore.collection('orders').doc(orderId).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}