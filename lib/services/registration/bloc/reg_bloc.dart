import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../api/dio_client.dart';
import '../../../view/utility/constants.dart';
import '../../../view/utility/utils.dart';
import '../../course/model/task_list_model.dart';
import '../../login/model/login_model.dart';
import '../../profile/model/entry_mdel.dart';
class RegBloc {
  final BehaviorSubject<List<Result>> mainListBS = BehaviorSubject<List<Result>>();

  registerUser({required String userName, required String email, required String password}) async {
    try {
      Map<String, dynamic> body = {"username": userName, "email": email, "password": password};
      if (await Utils.isNetWorkConnected()) {
        final response = await DioClient(Dio()).post(
          Endpoints.baseURl + Endpoints.registerUrl,
          data: jsonEncode(body),
          options: Options(headers: {'x-api-key': 'reqres-free-v1'}),
        );

        if (response != null) {
          if (response.statusCode == 200) {
            final loginModel = LoginModel.fromJson(response.data);
            if (loginModel.token != null) {
              ProfileEntryModel().regSuccess = true;
              Utils.showToast("User Registration SuccessFully..");
            } else {
              Utils.showToast("Registration Failed");
            }
          } else {
            Utils.showToast("Registration Failed");
          }
        } else {
          Utils.showToast("Something Went Wrong.");
        }
      } else {
        Utils.showToast("No Internet Connection");
      }
    } catch (e) {
      Utils.showToast("Registration Failed");
    }
  }
}
