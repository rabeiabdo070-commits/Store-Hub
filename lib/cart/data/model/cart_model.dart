class CartModel {
  final int productId;
  final String title;
  final String thumbnail;
  final double price;
  final int quantity;

  CartModel({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.quantity,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'title': title,
      'thumbnail': thumbnail,
      'price': price,
      'quantity': quantity,
    };
  }

  factory CartModel.formMap(Map<String, dynamic> map) {
    return CartModel(
      productId: map['roductId'],
      title: map['title'],
      thumbnail: map['thumbnail'],
      price: (map['price'] as num).toDouble(),
      quantity: map['quantity'],
    );
  }
  factory CartModel.fromMap(Map<String, dynamic> map) {
  return CartModel(
    productId: map['productId'],
    title: map['title'],
    thumbnail: map['thumbnail'],
    price: (map['price'] as num).toDouble(),
    quantity: map['quantity'],
  );
}
}
