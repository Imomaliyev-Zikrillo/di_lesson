import 'dart:convert';

class RandomDogModel {
  final String? url; // faqat rasm manzili saqlanadi

  RandomDogModel({this.url});

  factory RandomDogModel.fromRawJson(String str) =>
      RandomDogModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RandomDogModel.fromJson(Map<String, dynamic> json) =>
      RandomDogModel(url: json["image"]); // API'dagi 'image' kalitidan olamiz

  Map<String, dynamic> toJson() => {"image": url};
}
