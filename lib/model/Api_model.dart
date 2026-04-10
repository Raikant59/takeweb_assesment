class Data {
  final int id;
  final String title;
  final String description;
  final double price;
  final String Image;

  Data({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.Image,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'].toDouble(),
      Image: json['thumbnail'],
    );
  }
}