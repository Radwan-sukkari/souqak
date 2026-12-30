// To parse this JSON data, do
//
//     final adModel = adModelFromJson(jsonString);

import 'dart:convert';

AdModel adModelFromJson(String str) => AdModel.fromJson(json.decode(str));

String adModelToJson(AdModel data) => json.encode(data.toJson());

class AdModel {
  final List<Ad> data;

  AdModel({
    required this.data,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) => AdModel(
    data: List<Ad>.from(json["data"].map((x) => Ad.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Ad {
  final int id;
  final String title;
  final ImageModel image;

  Ad({
    required this.id,
    required this.title,
    required this.image,
  });

  factory Ad.fromJson(Map<String, dynamic> json) => Ad(
    id: json["id"],
    title: json["title"],
    image: ImageModel.fromJson(json["image"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "image": image.toJson(),
  };
}

class ImageModel {
  final int id;
  final String name;
  final String fileName;
  final String collection;
  final String url;
  final String size;
  final String extension;
  final String type;
  final String caption;

  ImageModel({
    required this.id,
    required this.name,
    required this.fileName,
    required this.collection,
    required this.url,
    required this.size,
    required this.extension,
    required this.type,
    required this.caption,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) => ImageModel(
    id: json["id"],
    name: json["name"],
    fileName: json["fileName"],
    collection: json["collection"],
    url: json["url"],
    size: json["size"],
    extension: json["extension"],
    type: json["type"],
    caption: json["caption"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "fileName": fileName,
    "collection": collection,
    "url": url,
    "size": size,
    "extension": extension,
    "type": type,
    "caption": caption,
  };
}
