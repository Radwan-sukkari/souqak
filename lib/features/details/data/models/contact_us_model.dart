// To parse this JSON data, do
//
//     final contactUsModel = contactUsModelFromJson(jsonString);

import 'dart:convert';

ContactUsModel contactUsModelFromJson(String str) => ContactUsModel.fromJson(json.decode(str));

String contactUsModelToJson(ContactUsModel data) => json.encode(data.toJson());

class ContactUsModel {
  final int? id;
  final String? whatsapp;
  final String? phone;
  final String? facebook;
  final String? instagram;
  final String? telegram;

  ContactUsModel({
    this.id,
    this.whatsapp,
    this.phone,
    this.facebook,
    this.instagram,
    this.telegram,
  });

  factory ContactUsModel.fromJson(Map<String, dynamic> json) => ContactUsModel(
    id: json["id"],
    whatsapp: json["whatsapp"],
    phone: json["phone"],
    facebook: json["facebook"],
    instagram: json["instagram"],
    telegram: json["telegram"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "whatsapp": whatsapp,
    "phone": phone,
    "facebook": facebook,
    "instagram": instagram,
    "telegram": telegram,
  };
}
