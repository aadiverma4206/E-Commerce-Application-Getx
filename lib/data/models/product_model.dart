class ProductModel {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  /// Convert object → Map (Firestore ke liye)
  Map<String, dynamic> toMap() {
    return {
      'name': name.trim(),
      'price': price,
      'imageUrl': imageUrl.trim(),
      'description': description.trim(),
    };
  }

  /// Map → Object (Safe parsing)
  factory ProductModel.fromMap(Map<String, dynamic>? map, String id) {
    return ProductModel(
      id: id,
      name: map?['name']?.toString() ?? '',
      price: _parsePrice(map?['price']),
      imageUrl: map?['imageUrl']?.toString() ?? '',
      description: map?['description']?.toString() ?? '',
    );
  }

  /// 🔥 Safe price parser (har case handle karega)
  static double _parsePrice(dynamic value) {
    if (value == null) return 0.0;

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(value.toString()) ?? 0.0;
  }

  /// Copy (state update ke liye)
  ProductModel copyWith({
    String? id,
    String? name,
    double? price,
    String? imageUrl,
    String? description,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
    );
  }

  @override
  String toString() {
    return 'ProductModel(id: $id, name: $name, price: $price, imageUrl: $imageUrl, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProductModel &&
            other.id == id &&
            other.name == name &&
            other.price == price &&
            other.imageUrl == imageUrl &&
            other.description == description;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      price.hashCode ^
      imageUrl.hashCode ^
      description.hashCode;
}