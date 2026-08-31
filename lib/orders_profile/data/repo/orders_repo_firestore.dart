import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../cart/data/model/cart_model.dart';
import '../model/order_model.dart';

class OrdersRepoFirestore {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  OrdersRepoFirestore({
    FirebaseFirestore? firestore,
    FirebaseAuth? firebaseAuth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Future<void> createOrder({
    required List<CartModel> items,
    required double total,
  }) async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('You must login first');
    }

    final orderDocument = _firestore.collection('orders').doc();

    final order = OrderModel(
      id: orderDocument.id,
      userId: user.uid,
      items: items,
      total: total,
      createdAt: DateTime.now(),
    );

    await orderDocument.set(order.toMap());
  }

  Future<List<OrderModel>> getMyOrders() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('You must login first');
    }

    final snapshot = await _firestore
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .get();

    final orders = snapshot.docs
        .map((doc) => OrderModel.fromMap(doc.id, doc.data()))
        .toList();

    orders.sort((first, second) => second.createdAt.compareTo(first.createdAt));

    return orders;
  }
}
