
import 'profile_model.dart';

class ProfileEntryModel {
  static final ProfileEntryModel _singleton = ProfileEntryModel._internal();

  ProfileEntryModel._internal();

  factory ProfileEntryModel() {
    return _singleton;
  }

  clear() {
    regSuccess = false;
  }

  ProfileModel profileModel = ProfileModel();
  bool regSuccess = false;
}
