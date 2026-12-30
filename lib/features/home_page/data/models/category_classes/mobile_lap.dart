class MobileAndLaptop {
  final int id;
  final String ?model;
  final String? year;
  final String ?brand;

  MobileAndLaptop({
    required this.id,
    required this.model,
    required this.year,
    required this.brand,
  });

  factory MobileAndLaptop.fromJson(Map<String, dynamic> json) => MobileAndLaptop(
    id: json["id"],
    model: json["model"],
    year: json["year"],
    brand: json["brand"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "model": model,
    "year": year,
    "brand": brand,
  };
}
