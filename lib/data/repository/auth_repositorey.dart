// login_repository.dart

import 'package:dartz/dartz.dart';
import 'package:pluto_app/data/enums/request_type.dart';
import 'package:pluto_app/data/models/common_response.dart';
import 'package:pluto_app/data/utils/network_util.dart';

class LoginRepository {
  /// The login function .
  Future<Either<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'login',
        body: {
          'email': email,
          'password': password,
        },
      ).then((value) {
        CommonResponse<Map<String, dynamic>> commonResponse = CommonResponse.fromJson(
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

  /// The registration function for a new user.
  Future<Either<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String gender,
    required int age,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'register', // The endpoint for user registration
        body: {
          'name': name,
          'email': email,
          'password': password,
          'gender': gender,
          'age': age,
        },
      ).then((value) {
        CommonResponse<Map<String, dynamic>> commonResponse = CommonResponse.fromJson(
          value,
        );

        if (commonResponse.getStatus) {
          // If registration is successful, you can return the user's data.
          return Right(commonResponse.data);
        } else {
          // If registration fails.
          return Left(commonResponse.message);
        }
      });
    } catch (e) {
      // In case of any unexpected error.
      return Left(e.toString());
    }
  }
}