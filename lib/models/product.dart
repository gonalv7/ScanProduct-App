class Product {
  String barcode = "";
  String id = "";
  String name = "";
  String? frontImage = "";
  String? ingredientsImage = "";
  String? nutritionalImage = "";
  String? frontImageUrl = "";

  Product({
    required this.barcode,
    required this.name,
    this.frontImage,
    this.ingredientsImage,
    this.nutritionalImage
  });
}