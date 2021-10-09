class Business {
  int? id;
  String name;

  Business({
    required this.id,
    required this.name,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(id: int.tryParse(json['id']), name: json['name']);
  }
}
