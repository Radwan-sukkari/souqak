// To parse this JSON data, do
//
//     final detailModel = detailModelFromJson(jsonString);

import 'dart:convert';

import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

DetailModel detailModelFromJson(String str) =>
    DetailModel.fromJson(json.decode(str));

String detailModelToJson(DetailModel data) => json.encode(data.toJson());

class DetailModel {
  final UrgentDiscount data;

  DetailModel({required this.data});

  factory DetailModel.fromJson(Map<String, dynamic> json) =>
      DetailModel(data: UrgentDiscount.fromJson(json["data"]));

  Map<String, dynamic> toJson() => {"data": data.toJson()};
}

class PrimaryImage {
  // final int id;
  // final String name;
  // final String fileName;
  // final String collection;
  final String url;

  // final String size;
  // final String type;
  // final String extension;
  // final String caption;
  // final int? width;
  // final int? height;
  // final String thumbnailUrl;

  PrimaryImage({
    // required this.id,
    // required this.name,
    // required this.fileName,
    // required this.collection,
    required this.url,
    // required this.size,
    // required this.type,
    // required this.extension,
    // required this.caption,
    // required this.width,
    // required this.height,
    // required this.thumbnailUrl,
  });

  factory PrimaryImage.fromJson(Map<String, dynamic> json) => PrimaryImage(
    // id: json["id"],
    // name: json["name"],
    // fileName: json["fileName"],
    // collection: json["collection"],
    url: json["url"],
    // size: json["size"],
    // type: json["type"],
    // extension: json["extension"],
    // caption: json["caption"],
    // width: json["width"],
    // height: json["height"],
    // thumbnailUrl: json["thumbnailUrl"],
  );

  Map<String, dynamic> toJson() => {
    // "id": id,
    // "name": name,
    // "fileName": fileName,
    // "collection": collection,
    "url": url,
    // "size": size,
    // "type": type,
    // "extension": extension,
    // "caption": caption,
    // "width": width,
    // "height": height,
    // "thumbnailUrl": thumbnailUrl,
  };
}

class SchoolClass {
  final int id;
  final String name;
  final String type;
  final List<PrimaryImage> images;
  final dynamic videos;

  SchoolClass({
    required this.id,
    required this.name,
    required this.type,
    required this.images,
    required this.videos,
  });

  factory SchoolClass.fromJson(Map<String, dynamic> json) => SchoolClass(
    id: json["id"],
    name: json["name"],
    type: json["type"],
    images: json["media"] == null
        ? []
        : List<PrimaryImage>.from(json["media"].map((x) => PrimaryImage.fromJson(x))),
    videos: json["videos"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
    "media": List<dynamic>.from(images.map((x) => x.toJson())),
    "videos": videos,
  };
}
