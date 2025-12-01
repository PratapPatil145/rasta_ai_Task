import 'package:dio/dio.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../api/dio_client.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/constants.dart';
import '../model/entry_mdel.dart';
import '../model/profile_model.dart';

class ProfileBloc {
  getProfileDetails({required String userID}) async {
    try {
      if (await Utils.isNetWorkConnected()) {
        final response = await DioClient(Dio()).get(
          "${Endpoints.baseURl + Endpoints.profileUrl}/$userID",
          options: Options(headers: {'x-api-key': 'reqres-free-v1'}),
        );

        if (response != null) {
          ProfileEntryModel profileEntryModel = ProfileEntryModel();
          ProfileModel model = ProfileModel.fromJson(response.data);
          profileEntryModel.profileModel = model;
        } else {
          ProfileModel();
        }
      } else {
        Utils.showToast("No Internet Connection");
        ProfileModel();
      }
    } catch (e) {
      Utils.showLog("Error in response API", e.toString());
      ProfileModel();
    }
  }
}
