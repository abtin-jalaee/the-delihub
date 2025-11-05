import 'package:cloud_firestore/cloud_firestore.dart';

class Vendor {
  final String id;
  final String name;
  final String ownerUid;
  final String phone;
  final String email;
  final String description;
  final String imageUrl;
  final bool isActive;
  final double rating;
  final int totalOrders;
  final DateTime createdAt;

  Vendor({
    required this.id,
    required this.name,
    required this.ownerUid,
    required this.phone,
    required this.email,
    required this.description,
    required this.imageUrl,
    required this.isActive,
    required this.rating,
    required this.totalOrders,
    required this.createdAt,
  });

  factory Vendor.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Vendor(
      id: doc.id,
      name: data['name'] ?? '',
      ownerUid: data['ownerUid'] ?? '',
      phone: data['phone'] ?? '',
      email: data['email'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      isActive: data['isActive'] ?? true,
      rating: (data['rating'] ?? 0).toDouble(),
      totalOrders: data['totalOrders'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}