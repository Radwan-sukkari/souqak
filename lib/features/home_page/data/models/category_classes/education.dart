import '../../../../details/data/models/detail_model.dart';

class School {
  final int id;
  final String workingDuration;
  final String? foundingDate;
  final String ?address;
  final String manager;
  final String managerDescription;
  final List<SchoolClass> schoolClasses;
  final PrimaryImage? managerImage;
  final PrimaryImage?primaryImage;
  final List<PrimaryImage> servicesImages;

  School({
    required this.id,
    required this.workingDuration,
     required this.foundingDate,
    required this.address,
    required this.manager,
    required this.managerDescription,
    required this.schoolClasses,
    required this.managerImage,
    required this.primaryImage,
    required this.servicesImages,
  });

  factory School.fromJson(Map<String, dynamic> json) => School(
    id: json["id"],
    workingDuration: json["workingDuration"],
    foundingDate: json["foundingDate"],
    address: json["address"]??" غير محدد",
    manager: json["manager"],
    managerDescription: json["managerDescription"],
    schoolClasses: json["schoolClasses"] == null
        ? []
        : List<SchoolClass>.from(json["schoolClasses"].map((x) => SchoolClass.fromJson(x))),
    managerImage: json["managerImage"] != null
        ? PrimaryImage.fromJson(json["managerImage"])
        : null,
    servicesImages: json["servicesImages"] == null
        ? []
        : List<PrimaryImage>.from(json["servicesImages"].map((x) => PrimaryImage.fromJson(x))),
    primaryImage: json["primaryImage"] != null
        ? PrimaryImage.fromJson(json["primaryImage"])
        : null,
  );
  Map<String, dynamic> toJson() => {
    "id": id,
    "workingDuration": workingDuration,
    "foundingDate": foundingDate,
    "address": address,
    "manager": manager,
    "managerDescription": managerDescription,
    "schoolClasses": List<dynamic>.from(schoolClasses.map((x) => x.toJson())),
    "managerImage": managerImage,
    "servicesImages": List<dynamic>.from(servicesImages.map((x) => x.toJson())),
    "primaryImage":primaryImage
  };
}
