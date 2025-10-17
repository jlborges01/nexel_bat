//
//
//
// ignore: non_constant_identifier_names
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:dio/dio.dart';

//
//
//
Future<String> chamarApiGet(
  Map<String, String?> bodySend,
  String url,
  String token,
  bool mostraLog,
) async {
  try {
    // inicializa o DIO
    var dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        sendTimeout: const Duration(seconds: 5),
      ),
    );

    if (token != '') {
      dio.options.headers['Content-type'] = 'application/json';
      dio.options.headers['Authorization'] = 'Bearer $token';
    }

    String ipServidor = usuario.ipServidor ?? '10.42.34.186';

    url = 'http://$ipServidor:5000$url';

    if (mostraLog) {
      print('================================');
      print('${DateTime.now().toIso8601String()} - chamada api get [$url] body [$bodySend] ');
    }

    final response = await dio.get(url, data: bodySend);

    //print('${DateTime.now().toIso8601String()} - resposta chamada api [$response]');

    if (response.statusCode == 401) {
      Get.offNamed('/semcomunicacao');
      return "autenticacao_token";
    }

    if (response.statusCode == 200) {
      return response.data;
    }
  } catch (e) {
    if (e.toString().contains('code of 401')) {
      Get.offNamed('/semcomunicacao');
      return "autenticacao_token";
    }
  }

  return 'erro';
}
