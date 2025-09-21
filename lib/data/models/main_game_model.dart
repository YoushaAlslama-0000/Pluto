

 import 'package:hive_flutter/hive_flutter.dart';
 part 'main_game_model.g.dart';
@HiveType(typeId:4)
class MainGameModel {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String? title;
  @HiveField(2)
  String? thumbnail;
  @HiveField(3)
  String? status;
  @HiveField(4)
  String? shortDescription;
  @HiveField(5)
  String? description;
  @HiveField(6)
  String? gameUrl;
  @HiveField(7)
  String? genre;
  @HiveField(8)
  String? platform;
  @HiveField(9)
  String? publisher;
  @HiveField(10)
  String? developer;
  @HiveField(11)
  String? releaseDate;
  @HiveField(12)
  String? freetogameProfileUrl;
  @HiveField(13)
  MinimumSystemRequirements? minimumSystemRequirements;
  @HiveField(14)
  List<Screenshots>? screenshots;
  @HiveField(88)
 int? lastUpdateMillis;

  MainGameModel(this.lastUpdateMillis, 
      {this.id,
      this.title,
      this.thumbnail,
      this.status,
      this.shortDescription,
      this.description,
      this.gameUrl,
      this.genre,
      this.platform,
      this.publisher,
      this.developer,
      this.releaseDate,
      this.freetogameProfileUrl,
      this.minimumSystemRequirements,
      this.screenshots});

  MainGameModel.fromJson(Map<String, dynamic> json) {
    lastUpdateMillis=DateTime.now().millisecondsSinceEpoch;
    id = json['id'];
    title = json['title'];
    thumbnail = json['thumbnail'];
    status = json['status'];
    shortDescription = json['short_description'];
    description = json['description'];
    gameUrl = json['game_url'];
    genre = json['genre'];
    platform = json['platform'];
    publisher = json['publisher'];
    developer = json['developer'];
    releaseDate = json['release_date'];
    freetogameProfileUrl = json['freetogame_profile_url'];
    minimumSystemRequirements = json['minimum_system_requirements'] != null
        ? MinimumSystemRequirements.fromJson(
            json['minimum_system_requirements'])
        : null;
    if (json['screenshots'] != null) {
      screenshots = <Screenshots>[];
      json['screenshots'].forEach((v) {
        screenshots!.add(Screenshots.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['lastUpdateMillis']=lastUpdateMillis;
    data['title'] = title;
    data['thumbnail'] = thumbnail;
    data['status'] = status;
    data['short_description'] = shortDescription;
    data['description'] = description;
    data['game_url'] = gameUrl;
    data['genre'] = genre;
    data['platform'] = platform;
    data['publisher'] = publisher;
    data['developer'] = developer;
    data['release_date'] = releaseDate;
    data['freetogame_profile_url'] = freetogameProfileUrl;
    if (minimumSystemRequirements != null) {
      data['minimum_system_requirements'] =
          minimumSystemRequirements!.toJson();
    }
    if (screenshots != null) {
      data['screenshots'] = screenshots!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
@HiveType(typeId: 5)
class MinimumSystemRequirements {
  @HiveField(0)
  String? os;
  @HiveField(1)
  String? processor;
  @HiveField(2)
  String? memory;
  @HiveField(3)
  String? graphics;
  @HiveField(4)
  String? storage;

  MinimumSystemRequirements(
      {this.os, this.processor, this.memory, this.graphics, this.storage});

  MinimumSystemRequirements.fromJson(Map<String, dynamic> json) {
    os = json['os'];
    processor = json['processor'];
    memory = json['memory'];
    graphics = json['graphics'];
    storage = json['storage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['os'] = os;
    data['processor'] = processor;
    data['memory'] = memory;
    data['graphics'] = graphics;
    data['storage'] = storage;
    return data;
  }
}
@HiveType(typeId: 6)
class Screenshots {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String? image;

  Screenshots({this.id, this.image});

  Screenshots.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['image'] = image;
    return data;
  }
}
