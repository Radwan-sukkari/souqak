// To parse this JSON data, do
//
//     final getFiltersModel = getFiltersModelFromJson(jsonString);

import 'dart:convert';

import 'package:ur_comfort_app/features/home_page/data/models/urgent_discount_model.dart';

GetFiltersModel getFiltersModelFromJson(String str) =>
    GetFiltersModel.fromJson(json.decode(str));

String getFiltersModelToJson(GetFiltersModel data) =>
    json.encode(data.toJson());

class GetFiltersModel {
  final EstateFilters? estate;
  final CarFilters? car;
  final List<String>? school;
  final ElectronicFilters? electronic;
  final BuildingFilters? building;
  final FarmFilters? farm;

  GetFiltersModel({
    this.estate,
    this.car,
    this.school,
    this.electronic,
    this.building,
    this.farm,
  });

  factory GetFiltersModel.fromJson(Map<String, dynamic> json) =>
      GetFiltersModel(
        estate:
            json["estate"] == null
                ? null
                : EstateFilters.fromJson(json["estate"]),
        car: json["car"] == null ? null : CarFilters.fromJson(json["car"]),
        school:
            json["school"] == null
                ? null
                : List<String>.from(json["school"].map((x) => x)),
        electronic:
            json["electronic"] == null
                ? null
                : ElectronicFilters.fromJson(json["electronic"]),
        building:
            json["building"] == null
                ? null
                : BuildingFilters.fromJson(json["building"]),
        farm: json["farm"]==null?null:FarmFilters.fromJson(json["farm"]),
      );

  Map<String, dynamic> toJson() => {
    "estate": estate?.toJson(),
    "car": car?.toJson(),
    "school": school,
    "electronic": electronic?.toJson(),
    "building": building?.toJson(),
  };
}

class FarmFilters {
  final List<int>? bedrooms;
  final List<int>? bathrooms;
  final List<int>? size;

  FarmFilters({
    required this.bedrooms,
    required this.bathrooms,
    required this.size,
  });

  factory FarmFilters.fromJson(Map<String, dynamic> json) => FarmFilters(
    bedrooms:
        json["bedrooms"] == null
            ? null
            : List<int>.from(json["bedrooms"].map((x) => x)),
    bathrooms:
        json["bathrooms"] == null
            ? null
            : List<int>.from(json["bathrooms"].map((x) => x)),
    size:
        json["size"] == null
            ? null
            : List<int>.from(json["size"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "bedrooms":
        bedrooms == null ? null : List<dynamic>.from(bedrooms!.map((x) => x)),
    "bathrooms":
        bedrooms == null ? null : List<dynamic>.from(bathrooms!.map((x) => x)),
    "size": bedrooms == null ? null : List<dynamic>.from(size!.map((x) => x)),
  };
}

class BuildingFilters {
  final List<String>? type;
  final List<String>? brand;
  final List<String>? options;

  BuildingFilters({this.type, this.brand, this.options});

  factory BuildingFilters.fromJson(Map<String, dynamic> json) =>
      BuildingFilters(
        type:
            json["type"] == null
                ? null
                : List<String>.from(json["type"].map((x) => x)),
        brand:
            json["brand"] == null
                ? null
                : List<String>.from(json["brand"].map((x) => x)),
        options:
            json["options"] == null
                ? null
                : List<String>.from(json["options"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "type": type == null ? null : List<dynamic>.from(type!.map((x) => x)),
    "brand": brand == null ? null : List<dynamic>.from(brand!.map((x) => x)),
    "options":
        options == null ? null : List<dynamic>.from(options!.map((x) => x)),
  };
}

class CarFilters {
  final List<String>? model;
  final List<String>? year;
  final List<String>? kilo;

  CarFilters({this.model, this.year, this.kilo});

  factory CarFilters.fromJson(Map<String, dynamic> json) => CarFilters(
    model: json["model"] == null
        ? null
        : List<String>.from(
      (json["model"] as Map<String, dynamic>).values.map((x) => x),
    ),
    year: json["year"] == null
        ? null
        : List<String>.from(
      (json["year"] as Map<String, dynamic>).values.map((x) => x),
    ),
    kilo: json["kilo"] == null
        ? null
        : List<String>.from(
      (json["kilo"] as Map<String, dynamic>).values.map((x) => x),
    ),
  );

  Map<String, dynamic> toJson() => {
    "model": model == null ? null : List<String>.from(model!.map((x) => x)),
    "year": year == null ? null : List<String>.from(year!.map((x) => x)),
    "kilo": kilo == null ? null : List<String>.from(kilo!.map((x) => x)),
  };
}

class ElectronicFilters {
  final List<String>? model;
  final List<String>? brand;
  final List<String>? year;

  ElectronicFilters({this.model, this.brand, this.year});

  factory ElectronicFilters.fromJson(Map<String, dynamic> json) =>
      ElectronicFilters(
        model:
            json["model"] == null
                ? null
                : List<String>.from(json["model"].map((x) => x)),
        brand:
            json["brand"] == null
                ? null
                : List<String>.from(json["brand"].map((x) => x)),
        year:
            json["year"] == null
                ? null
                : List<String>.from(json["year"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "model": model == null ? null : List<dynamic>.from(model!.map((x) => x)),
    "brand": brand == null ? null : List<dynamic>.from(brand!.map((x) => x)),
    "year": year == null ? null : List<dynamic>.from(year!.map((x) => x)),
  };
}

class EstateFilters {
  final List<int>? rooms;
  final List<String>? area;
  final List<int>? floorsNumber;
  final List<bool>? isFurnished;
  final List<String>? floor;
  final List<String>? type;

  EstateFilters({
    this.rooms,
    this.area,
    this.floorsNumber,
    this.isFurnished,
    this.floor,
    this.type

  });

  factory EstateFilters.fromJson(Map<String, dynamic> json) => EstateFilters(
    rooms:
        json["rooms"] == null
            ? null
            : List<int>.from(json["rooms"].map((x) => x)),
    area:
        json["area"] == null
            ? null
            : List<String>.from(json["area"].map((x) => x)),
    floorsNumber:
        json["floorsNumber"] == null
            ? null
            : List<int>.from(json["floorsNumber"].map((x) => x)),
    isFurnished:
        json["isFurnished"] == null
            ? null
            : List<bool>.from(json["isFurnished"].map((x) => x)),
    floor:
        json["floor"] == null
            ? null
            : List<String>.from(json["floor"].map((x) => x)),
    type: json["type"] == null ? [] : List<String>.from(json["type"]!.map((x) => x)),

  );

  Map<String, dynamic> toJson() => {
    "rooms": rooms == null ? null : List<dynamic>.from(rooms!.map((x) => x)),
    "area": area == null ? null : List<dynamic>.from(area!.map((x) => x)),
    "floorsNumber":
        floorsNumber == null
            ? null
            : List<dynamic>.from(floorsNumber!.map((x) => x)),
    "isFurnished":
        isFurnished == null
            ? null
            : List<dynamic>.from(isFurnished!.map((x) => x)),
    "floor": floor == null ? null : List<dynamic>.from(floor!.map((x) => x)),
    "type": type == null ? [] : List<dynamic>.from(type!.map((x) => x)),

  };
}
