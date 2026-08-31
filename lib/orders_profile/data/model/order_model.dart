import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../cart/data/model/cart_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<CartModel> items;
  final double total;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'total': total,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory OrderModel.fromMap(String id, Map<String, dynamic> map) {
    return OrderModel(
      id: id,
      userId: map['userId'],
      items: (map['items'] as List)
          .map((item) => CartModel.fromMap(Map<String, dynamic>.from(item)))
          .toList(),
      total: (map['total'] as num).toDouble(),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
