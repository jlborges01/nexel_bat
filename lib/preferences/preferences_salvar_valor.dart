//
//
//
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
Future<void> salvarPreferencesIpServidor(String nome, String valor) async {
  //
  try {
    //
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(nome, valor);
    //
  } catch (e) {
    print('erro: [$e]');
  }
  //
}
