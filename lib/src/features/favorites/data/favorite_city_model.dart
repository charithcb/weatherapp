class FavoriteCity {
  final int? id;
  final String city;

  FavoriteCity({
    this.id,
    required this.city,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "city": city,
    };
  }

  factory FavoriteCity.fromMap(Map<String, dynamic> map) {
    return FavoriteCity(
      id: map["id"] as int?,
      city: map["city"] as String,
    );
  }
}
