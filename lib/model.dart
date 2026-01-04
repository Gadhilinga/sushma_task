// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

List<GettingDataModel> welcomeFromJson(String str) => List<GettingDataModel>.from(json.decode(str).map((x) => GettingDataModel.fromJson(x)));

String welcomeToJson(List<GettingDataModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GettingDataModel {
  final int? userId;
  final int? id;
  final String? title;
  final String? body;

  GettingDataModel({
    this.userId,
    this.id,
    this.title,
    this.body,
  });

  factory GettingDataModel.fromJson(Map<String, dynamic> json) => GettingDataModel(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        body: json["body"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "id": id,
        "title": title,
        "body": body,
      };
}
