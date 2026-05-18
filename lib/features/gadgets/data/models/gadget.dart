class Gadget {
  final String id;
  final String name;
  final GadgetData data;

  const Gadget({
    required this.id,
    required this.name,
    required this.data,
  });

  factory Gadget.fromJson(Map<String, dynamic> json) {
    return Gadget(
      id:   json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      data: GadgetData.fromJson(
        (json['data'] is Map<String, dynamic>)
            ? json['data'] as Map<String, dynamic>
            : {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'data': data.toJson(),
    };
  }
}

class GadgetData {
  final int year;
  final double price;
  final String category;
  final String description;

  const GadgetData({
    required this.year,
    required this.price,
    required this.category,
    required this.description,
  });

  factory GadgetData.fromJson(Map<String, dynamic> json) {
    return GadgetData(
      year:        (json['year'] as num?)?.toInt() ?? DateTime.now().year,
      price:       (json['price'] as num?)?.toDouble() ?? 0.0,
      category:    json['category']?.toString() ?? 'Other',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'year':        year,
      'price':       price,
      'category':    category,
      'description': description,
    };
  }
}