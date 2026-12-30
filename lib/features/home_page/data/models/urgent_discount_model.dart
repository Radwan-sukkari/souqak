// To parse this JSON data, do
//
//     final urgentDiscountModel = urgentDiscountModelFromJson(jsonString);

import 'dart:convert';

import '../../../details/data/models/detail_model.dart';
import 'category_classes/buildings_material.dart';
import 'category_classes/car.dart';
import 'category_classes/education.dart';
import 'category_classes/estate.dart';
import 'category_classes/farm.dart';
import 'category_classes/mobile_lap.dart';

UrgentDiscountModel urgentDiscountModelFromJson(String str) =>
    UrgentDiscountModel.fromJson(json.decode(str));

String urgentDiscountModelToJson(UrgentDiscountModel data) =>
    json.encode(data.toJson());

class UrgentDiscountModel {
  final List<UrgentDiscount> data;

  UrgentDiscountModel({required this.data});

  factory UrgentDiscountModel.fromJson(Map<String, dynamic> json) =>
      UrgentDiscountModel(
        data: List<UrgentDiscount>.from(
          json["data"].map((x) => UrgentDiscount.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class UrgentDiscount {
  final int id;
  final String? title;
  final String ?slug;
  final String? description;
  final int? price;
  final int ?isUrgent;
  final int ?discount;
  final int? view;
  final String? address;
  final Estate? estate;
  final School? school;
  final Car? car;
  final MobileAndLaptop? mobileAndLaptop;
  final Farm? farm;
  final Building? building;

  final PrimaryImage ?primaryImage;
  final List<PrimaryImage> ?  media;

  UrgentDiscount({
    required this.id,
     this.title,
    required this.slug,
    required this.description,
    required this.price,
    required this.isUrgent,
     this.discount,
    required this.view,
    required this.address,
    required this.estate,
    required this.school,
    required this.car,
    required this.mobileAndLaptop,
    required this.farm,
    required this.building,
     this.primaryImage,
    required this.media,
  });

  factory UrgentDiscount.fromJson(Map<String, dynamic> json) => UrgentDiscount(
    id: json["id"],
    title: json["title"],
    slug: json["slug"],
    description: json["description"],
    price: json["price"],
    isUrgent: json["isUrgent"],
    discount: json["discount"],
    view: json["view"],
    address: json["address"],
    estate: json["estate"] == null ? null : Estate.fromJson(json["estate"]),
    school: json["school"] == null ? null : School.fromJson(json["school"]),
    car: json["car"] == null ? null : Car.fromJson(json["car"]),
    mobileAndLaptop:
        json["electronic"] == null
            ? null
            : MobileAndLaptop.fromJson(json["electronic"]),
    farm: json["farm"] == null ? null : Farm.fromJson(json["farm"]),
    building: json["building"] == null ? null : Building.fromJson(json["building"]),

    primaryImage:json['primaryImage']==null?null: PrimaryImage.fromJson(json["primaryImage"]),
    media:
        json["media"] == null
            ? []
            : List<PrimaryImage>.from(json["media"]!.map((x) => PrimaryImage.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "slug": slug,
    "description": description,
    "price": price,
    "isUrgent": isUrgent,
    "discount": discount,
    "view": view,
    "address": address,
    "estate": estate?.toJson(),
    "school": school,
    "car": car?.toJson(),
    "electronic": mobileAndLaptop?.toJson(),
    "farm": farm?.toJson(),
    "building": building?.toJson(),

    "primaryImage": primaryImage,
    "images":
        media == null
            ? []
            : List<PrimaryImage>.from(media!.map((x) => x.toJson())),
  };
}





