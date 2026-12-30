// To parse this JSON data, do
//
//     final teachersAndImagesClassModel = teachersAndImagesClassModelFromJson(jsonString);

import 'dart:convert';

import 'package:ur_comfort_app/features/details/data/models/detail_model.dart';

TeachersAndImagesClassModel teachersAndImagesClassModelFromJson(String str) => TeachersAndImagesClassModel.fromJson(json.decode(str));

String teachersAndImagesClassModelToJson(TeachersAndImagesClassModel data) => json.encode(data.toJson());

class TeachersAndImagesClassModel {
  final Data data;

  TeachersAndImagesClassModel({
    required this.data,
  });

  factory TeachersAndImagesClassModel.fromJson(Map<String, dynamic> json) => TeachersAndImagesClassModel(
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
  };
}

class Data {
  final int id;
  final String name;
  final String type;
  final List<Teacher> teachers;
  final List<PrimaryImage> media;

  Data({
    required this.id,
    required this.name,
    required this.type,
    required this.teachers,
    required this.media,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    name: json["name"],
    type: json["type"],
    teachers: List<Teacher>.from(json["teachers"].map((x) => Teacher.fromJson(x))),
    media: List<PrimaryImage>.from(json["media"].map((x) => PrimaryImage.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
    "teachers": List<dynamic>.from(teachers.map((x) => x.toJson())),
    "media": List<PrimaryImage>.from(media.map((x) => x.toJson())),
  };
}


class Teacher {
  final int id;
  final String name;
  final int schoolId;
  final String jobTitle;
  final PrimaryImage? image;

  Teacher({
    required this.id,
    required this.name,
    required this.schoolId,
    required this.jobTitle,
    required this.image,
  });

  factory Teacher.fromJson(Map<String, dynamic> json) => Teacher(
    id: json["id"],
    name: json["name"],
    schoolId: json["school_id"],
    jobTitle: json["jobTitle"],
    image: json["image"] != null ? PrimaryImage.fromJson(json["image"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "school_id": schoolId,
    "jobTitle": jobTitle,
    "image": image,
  };
}
