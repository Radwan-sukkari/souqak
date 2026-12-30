class Car {
  final int id;
  final String ?model;
  final String ?year;
  final int? kilo;

  Car({
    required this.id,
    required this.model,
    required this.year,
    required this.kilo,
  });

  factory Car.fromJson(Map<String, dynamic> json) => Car(
    id: json["id"],
    model: json["model"],
    year: json["year"],
    kilo: json["kilo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "model": model,
    "year": year,
    "kilo": kilo,
  };
}
