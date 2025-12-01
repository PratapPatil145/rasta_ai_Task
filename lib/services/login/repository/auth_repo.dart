import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';

import 'package:injectable/injectable.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../api/dio_client.dart';
import '../../../api/failure.dart';
import '../../../view/utility/constants.dart';
import '../../../view/utility/utils.dart';
import '../model/login_model.dart';

@LazySingleton()
class AuthRepository {
  DioClient dioClient;

  AuthRepository(this.dioClient);

  Future<Either<Failure, LoginModel>> signIn({
    String? userName,
    String? password,
  }) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      bool isConnected = await Utils.isNetWorkConnected();
      if (isConnected) {
        print("url  ${Endpoints.baseURl + Endpoints.authenticationLogin}");
        final resp = await dioClient.post(
          Endpoints.baseURl + Endpoints.authenticationLogin,
          data: {
            "username": userName,
            "email": userName,
            "password": password ?? "",
          },
          options: Options(headers: {'x-api-key': 'reqres-free-v1'}),
        );

        if (resp != null) {
          if (resp.statusCode == 200) {
            final loginModel = LoginModel.fromJson(resp.data);
            if (loginModel.token != null) {
              pref.setBool(SharedKeys.login, true);
              print("login done ${pref.getBool(SharedKeys.login)}");
              return Right(loginModel);
            } else {
              Utils.showToast("Login Failed");
              return const Left(Failure.anotherFailure("Login Failed"));
            }
          } else {
            return const Left(Failure.serverError());
          }
        } else {
          return const Left(Failure.serverError());
        }
      } else {
        Utils.showToast('Connect to Internet first!');
      }
    } catch (e) {
      print(e);
    }
    Utils.showToast("Login Failed");
    return const Left(Failure.serverError());
  }
}

class AlreadyLoggedIn {
  String? success;
  String? msg;

  AlreadyLoggedIn({this.success, this.msg});

  factory AlreadyLoggedIn.fromMap(Map<String, dynamic> json) =>
      AlreadyLoggedIn(success: json["Success"], msg: json["Msg"]);

  Map<String, dynamic> toMap() => {"Success": success, "Msg": msg};
}
