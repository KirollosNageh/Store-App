class ProductModel {
  final int id;
  final String title;
  final String price;
  final String description;
  final String category;
  final String image;

  final Rating rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });
  factory ProductModel.fromJson(Map<String, dynamic> jsonData) {
    return ProductModel(
      id: int.parse(
        jsonData['id'].toString(),
      ), // 💚 تأكد إن id رقم حتى لو جاي String
      title: jsonData['title'] ?? '', // 💚 fallback لو null
      price: jsonData['price'].toString().trim(),
      // 💚 يحول String أو int لـ double بأمان، وtrim لأي مسافات
      description: jsonData['description'] ?? '', // 💚 fallback لو null
      category: jsonData['category'] ?? '', // 💚 fallback لو null
      image: jsonData['image'] ?? '', // 💚 fallback لو null
      rating: jsonData['rating'] != null
          ? Rating.fromJson(jsonData['rating'])
          : Rating(rate: 0.0, count: 0),
      // 💚 fallback لو rating null لتجنب NoSuchMethodError
    );
  }
}

class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> jsonData) {
    return Rating(
      rate: double.tryParse(jsonData['rate'].toString()) ?? 0.0,
      // 💚 يحول أي String أو int لـ double بأمان
      count: int.tryParse(jsonData['count'].toString()) ?? 0,
      // 💚 يحول أي String أو double لـ int بأمان
    );
  }

  //   factory ProductModel.fromJson(jsonData) {
  //     return ProductModel(
  //       id: jsonData['id'] as int,
  //       title: jsonData['title'],
  //       price: jsonData['price'].toString().trim(),
  //       description: jsonData['description'],
  //       category: jsonData['category'],
  //       image: jsonData['image'],
  //       rating: Rating.fromJson(jsonData['rating']),
  //     );
  //   }
  // }

  // class Rating {
  //   final double rate;
  //   final int count;

  //   Rating({required this.rate, required this.count});

  //   factory Rating.fromJson(jsonData) {
  //     return Rating(
  //       rate: (jsonData['rate'] as num).toDouble(),
  //       count: jsonData['count'],
  //     );
  //   }
}
