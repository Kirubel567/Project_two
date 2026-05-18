class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final ProductRating rating;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id:          (json['id'] as num?)?.toInt() ?? 0,
      title:       json['title']?.toString() ?? '',
      price:       (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
      category:    json['category']?.toString() ?? '',
      image:       json['image']?.toString() ?? '',
      rating: ProductRating.fromJson(
        json['rating'] is Map<String, dynamic>
            ? json['rating'] as Map<String, dynamic>
            : {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title':       title,
      'price':       price,
      'description': description,
      'category':    category,
      'image':       image,
    };
  }
}

class ProductRating {
  final double rate;
  final int count;

  const ProductRating({required this.rate, required this.count});

  factory ProductRating.fromJson(Map<String, dynamic> json) {
    return ProductRating(
      rate:  (json['rate'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }
}