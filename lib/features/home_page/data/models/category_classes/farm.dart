class Farm {
  final int id;
  final String ?type;
  final int? bedrooms;
  final int? bathrooms;
  final int? floorsNumber;
  final int ?size;

  Farm({
    required this.id,
    required this.type,
    required this.bedrooms,
    required this.bathrooms,
    required this.floorsNumber,
    required this.size,
  });

  factory Farm.fromJson(Map<String, dynamic> json) => Farm(
    id: json["id"],
    type: json["type"],
    bedrooms: json["bedrooms"],
    bathrooms: json["bathrooms"],
    floorsNumber: json["floorsNumber"],
    size: json["size"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "bedrooms": bedrooms,
    "bathrooms": bathrooms,
    "floorsNumber": floorsNumber,
    "size": size,
  };
}
