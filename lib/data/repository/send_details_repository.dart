// game_repository.dart

import 'package:dartz/dartz.dart';
import 'package:pluto_app/data/enums/request_type.dart';
import 'package:pluto_app/data/models/common_response.dart';
import 'package:pluto_app/data/utils/network_util.dart';

class SendDetailsRepository {
  Future<Either<String, dynamic>> sendGameId({
    required int gameId,
    required String userId,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/download', 
        body: {
          'game_id': gameId,
          'user_id': userId,
        },
      ).then((value) {
        CommonResponse<dynamic> commonResponse = CommonResponse.fromJson(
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