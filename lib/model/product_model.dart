class ProductModel {
  String id;
  String name;
  double price;
  String desc;
  String? imageUrl;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.desc,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'desc': desc,
      'imageUrl': imageUrl,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      desc: map['desc'] as String? ?? '',
      imageUrl: map['imageUrl'] as String?,
    );
  }

  String? get image => imageUrl;
}
