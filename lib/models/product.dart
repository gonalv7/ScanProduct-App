class Product {
  String? barcode = "";
  int? id = -1;
  String? name = "";
  String? frontImage;
  String? ingredientsImage = "";
  String? nutritionalImage = "";
  String? frontImageUrl = "";

  Product({
    this.id,
    required this.barcode,
    required this.name,
    this.frontImage = '',
    this.ingredientsImage,
    this.nutritionalImage,
    this.frontImageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json['id']),
      name: json['name'],
      barcode: json['barcode'],
      frontImageUrl: json['main_photo'],
    );
  }
}
