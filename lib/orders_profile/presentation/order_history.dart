import 'package:flutter/material.dart';

import '../data/model/order_model.dart';
import '../data/repo/orders_repo_firestore.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: FutureBuilder<List<OrderModel>>(
        future: OrdersRepoFirestore().getMyOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return const Center(child: Text('No orders yet'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];

              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.receipt_long,
                    color: Colors.deepPurple,
                  ),
                  title: Text('Order #${order.id.substring(0, 6)}'),
                  subtitle: Text(
                    '${order.items.length} item(s) - '
                    '${order.createdAt.toString().substring(0, 16)}',
                  ),
                  trailing: Text(
                    '\$${order.total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
