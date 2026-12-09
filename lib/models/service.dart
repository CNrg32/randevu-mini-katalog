/// Katalogdaki bir hizmet (ürün). Veriler assets/data/services.json dosyasından okunur.
class Service {
  const Service({
    required this.id,
    required this.name,
    required this.business,
    required this.category,
    required this.location,
    required this.price,
    required this.durationMin,
    required this.rating,
    required this.reviewCount,
    required this.image,
    required this.description,
    required this.features,
  });

  final int id;
  final String name;
  final String business;
  final String category;
  final String location;

  /// 0 ise ücret işletmede ödenir (ör. restoran masası).
  final double price;
  final int durationMin;
  final double rating;
  final int reviewCount;
  final String image;
  final String description;
  final List<String> features;

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] as int,
      name: json['name'] as String,
      business: json['business'] as String,
      category: json['category'] as String,
      location: json['location'] as String,
      price: (json['price'] as num).toDouble(),
      durationMin: json['durationMin'] as int,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      image: json['image'] as String,
      description: json['description'] as String,
      features: List<String>.from(json['features'] as List? ?? const []),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'business': business,
        'category': category,
        'location': location,
        'price': price,
        'durationMin': durationMin,
        'rating': rating,
        'reviewCount': reviewCount,
        'image': image,
        'description': description,
        'features': features,
      };
}
