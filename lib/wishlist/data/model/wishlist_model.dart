class WishlistModel {
  final int productId;
  final String title;
  final String thumbnail;
  final double price;

  WishlistModel({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'title': title,
      'thumbnail': thumbnail,
      'price': price,
    };
  }

  factory WishlistModel.fromMap(Map<String, dynamic> map) {
    return WishlistModel(
      productId: map['productId'],
      title: map['title'],
      thumbnail: map['thumbnail'],
      price: (map['price'] as num).toDouble(),
    );
  }
}
