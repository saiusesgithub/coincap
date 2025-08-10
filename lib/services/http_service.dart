import 'package:dio/dio.dart';
import '../models/app_config.dart';
import 'package:get_it/get_it.dart';

class HttpService {
  final Dio dio = Dio();

  AppConfig? _appConfig;
  String? _baseURL;

  HttpService() {
    _appConfig = GetIt.instance.get<AppConfig>();
    _baseURL = _appConfig!.COIN_API_BASE_URL;
  }

  // ignore: body_might_complete_normally_nullable
  Future<Response?> get(String _path) async {
    try {
      String _url = "$_baseURL$_path";
      Response? _response = await dio.get(_url);
      return _response;
    } catch (e) {
      print('HTTPService: Unable to perform get request');
      print(e);
    }
  }
}
