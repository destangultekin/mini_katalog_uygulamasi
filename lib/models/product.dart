class Product {
  final String id;
  final String name;
  final String subtitle;
  final String description;
  final double price;
  final String category;
  final String imagePath;
  final String sizeSpec;
  final String audioSpec;
  final String colorsSpec;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.category,
    required this.imagePath,
    required this.sizeSpec,
    required this.audioSpec,
    required this.colorsSpec,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      imagePath: json['imagePath'] as String,
      sizeSpec: json['sizeSpec'] as String? ?? 'Standart',
      audioSpec: json['audioSpec'] as String? ?? 'Stereo',
      colorsSpec: json['colorsSpec'] as String? ?? 'Çoklu Renk',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'description': description,
      'price': price,
      'category': category,
      'imagePath': imagePath,
      'sizeSpec': sizeSpec,
      'audioSpec': audioSpec,
      'colorsSpec': colorsSpec,
    };
  }
}