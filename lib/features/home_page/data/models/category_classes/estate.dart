class Estate {
  final int id;
  final int? rooms;
  final String? area;
  final int? floorsNumber;
  final bool? isFurnished;
  final String? floor;
  final String? type;


  Estate({
    required this.id,
    required this.rooms,
    required this.area,
    required this.floorsNumber,
    required this.isFurnished,
    required this.floor,
    required this.type,
  });

  factory Estate.fromJson(Map<String, dynamic> json) => Estate(
    id: json["id"],
    rooms: json["rooms"],
    area: json["area"],
    floorsNumber: json["floorsNumber"],
    isFurnished: json["isFurnished"],
    floor: json["floor"],
    type: json["type"],

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rooms": rooms,
    "area": area,
    "floorsNumber": floorsNumber,
    "isFurnished": isFurnished,
    "floor": floor,
    "type":type
  };
}
