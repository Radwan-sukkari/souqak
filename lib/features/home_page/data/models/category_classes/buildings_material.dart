class Building {
  final String? type;
  final String? brand;
  final String? options;

  Building({
    this.type,
    this.brand,
    this.options,
  });

  factory Building.fromJson(Map<String, dynamic> json) => Building(
    type: json["type"],
    brand: json["brand"],
    options: json["options"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "brand": brand,
    "options": options,
  };
}