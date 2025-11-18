class Anime {
  final int id;
  final String title;
  final String imageUrl;
  final double price;
  final String description;

  Anime({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.description,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      id: int.tryParse(json['id'].toString())  ?? 0,
      title: json['title']  ?? '',
      imageUrl: json['image']  ?? '',
      price: double.tryParse(json['price'].toString())  ?? 0,
      description: json['description']  ?? ''
    );
  }
}