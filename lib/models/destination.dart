class Destination {
  final int id;
  final String name, country, description, imagePath;
  final double price, rating, latitude, longitude;
  final bool isTunisia, isPopular;
  bool isFavorite = false;
  Destination(
    this.id,
    this.name,
    this.country,
    this.description,
    this.imagePath,
    this.price,
    this.rating,
    this.latitude,
    this.longitude,
    this.isTunisia,
    this.isPopular,
  );
  String get mapsUrl => Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': '$latitude,$longitude',
  }).toString();
  String get shareText => '$name — $country\n$description\n$mapsUrl';
}
