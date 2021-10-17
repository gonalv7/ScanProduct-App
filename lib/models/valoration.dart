class Valoration {
  String? id = "";
  int? productId = -1;
  bool? excessFat = false;
  bool? excessSaturatedFat = false;
  bool? excessSodium = false;
  bool? excessSugar = false;
  bool? onDisplay = false;
  bool? onSale = false;
  String? comments = "";
  String? establishmentId = "";

  Valoration({
    this.id,
    this.productId,
    this.excessFat,
    this.excessSaturatedFat,
    this.excessSodium,
    this.excessSugar,
    this.onDisplay,
    this.onSale,
    this.comments,
    this.establishmentId,
  });

  factory Valoration.fromJson(Map<String, dynamic> json) {
    return Valoration();
  }
}
