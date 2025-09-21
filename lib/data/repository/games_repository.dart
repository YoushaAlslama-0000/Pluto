import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:pluto_app/data/enums/request_type.dart';
import 'package:pluto_app/data/models/common_response.dart';

import 'package:pluto_app/data/models/main_game_model.dart';
import 'package:pluto_app/data/utils/network_util.dart';

class GamesRepository {
  final String apiUrl = 'https://www.freetogame.com/api/games';

  // Future<List<MainGameModel>> getAllGames() async {
  //   final response = await http.get(Uri.parse(apiUrl));

  //   if (response.statusCode == 200) {
  //     List<dynamic> data = json.decode(response.body);
  //     return data.map((json) => MainGameModel.fromJson(json)).toList();
  //   } else {
  //     throw Exception('Failed to load games');
  //   }
  // }

  Future<MainGameModel> fetchGameDetails(int id) async {
    final String apiUrl = 'https://www.freetogame.com/api/game?id=$id';
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      return MainGameModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load game details');
    }
  }

  Future<Either<String, List<MainGameModel>>> getAllGames() async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'games',
      ).then((value) {
        CommonResponse<List<dynamic>> commonResponse = CommonResponse.fromJson(
          value,
        );

        if (commonResponse.getStatus) {
          List<MainGameModel> result = [];

          for (var element in commonResponse.data!) {
            result.add(element);
          }
          return Right(result);
        } else {
          return Left(commonResponse.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }
}
