class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.description = '',
  });

  final int id;
  final String title;
  final double price;
  final String imageUrl;
  final String description;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      description: (json['description'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
    };
  }

  Product copyWith({
    int? id,
    String? title,
    double? price,
    String? imageUrl,
    String? description,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is Product &&
        other.id == id &&
        other.title == title &&
        other.price == price &&
        other.imageUrl == imageUrl &&
        other.description == description;
  }

  @override
  int get hashCode => Object.hash(id, title, price, imageUrl, description);
}
