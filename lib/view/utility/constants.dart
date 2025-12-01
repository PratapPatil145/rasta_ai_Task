class Endpoints {
  Endpoints._();

  // base url
  // static const String baseUrl = "http://192.168.29.26:8002";

  /// Live Url
  // static const String baseUrl = "";

  // receiveTimeout
  static const int receiveTimeout = 50000;

  // connectTimeout
  static const int connectionTimeout = 50000;

  static const String baseURl = "https://reqres.in/";

  static final String authenticationLogin = "api/login";
  static final String profileUrl = "api/users";
  static final String registerUrl = "api/register";
  static final String taskUrl = "https://jsonplaceholder.typicode.com/todos/";
}

class SharedKeys {
  static const String login = "";
}


class Constants{
  static bool isNetworkShowFirstTime = true;
}