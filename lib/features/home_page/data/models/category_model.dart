// To parse this JSON data, do
//
//     final categoryModel = categoryModelFromJson(jsonString);

import 'dart:convert';

CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

class CategoryModel {
  final List<Category> category;

  CategoryModel({
    required this.category,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    category: List<Category>.from(json["category"].map((x) => Category.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "category": List<dynamic>.from(category.map((x) => x.toJson())),
  };
}

class Category {
  final String idName;
  final String title;
  final String imageUrl;
  final String icon;

  Category({
    required this.idName,
    required this.title,
    required this.imageUrl,
    required this.icon,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    idName: json["id_name"],
    title: json["title"],
    imageUrl: json["image_url"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "id_name": idName,
    "title": title,
    "image_url": imageUrl,
    "icon": icon,
  };
}
