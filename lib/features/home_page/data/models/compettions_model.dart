// To parse this JSON data, do
//
//     final competitionModel = competitionModelFromJson(jsonString);

import 'dart:convert';

CompetitionModel competitionModelFromJson(String str) => CompetitionModel.fromJson(json.decode(str));

String competitionModelToJson(CompetitionModel data) => json.encode(data.toJson());

class CompetitionModel {
  final List<Competition>? data;

  CompetitionModel({
    this.data,
  });

  factory CompetitionModel.fromJson(Map<String, dynamic> json) => CompetitionModel(
    data: json["data"] == null ? [] : List<Competition>.from(json["data"]!.map((x) => Competition.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Competition {
  final int? id;
  final String? url;
  final String? title;

  Competition({
    this.id,
    this.url,
    this.title,
  });

  factory Competition.fromJson(Map<String, dynamic> json) => Competition(
    id: json["id"],
    url: json["url"],
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "url": url,
    "title": title,
  };
}
