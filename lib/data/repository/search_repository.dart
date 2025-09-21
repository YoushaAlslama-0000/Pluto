// search_repository.dart

import 'package:dartz/dartz.dart';
import 'package:pluto_app/data/enums/request_type.dart';
import 'package:pluto_app/data/models/common_response.dart';
import 'package:pluto_app/data/utils/network_util.dart';

class SearchRepository {
  //full search
  Future<Either<String, dynamic>> searchGames({
    required int age,
    required String category,
    required int minRating,
    required int maxRating,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'api/search', 
        params: {
          'age': age.toString(),
          'category': category,
          'min_rating': minRating.toString(),
          'max_rating': maxRating.toString(),
        },
      ).then((value) {
        CommonResponse<List<dynamic>> commonResponse = CommonResponse.fromJson(
          value,
        );

        if (commonResponse.getStatus) {
          return Right(commonResponse.data);
        } else {
          return Left(commonResponse.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }
}