//
//
//
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nexel/main.dart';

//
//
//
void gravarPreferenceUsuario() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('codRecordUser', usuario.codRecord ?? '');
  await prefs.setString('nomeUsuario', usuario.nomeUsuario ?? '');
  await prefs.setString('codRecordFabrica', usuario.codRecordFabrica ?? '');
  await prefs.setString('codFabrica', usuario.codFabrica ?? '');
  await prefs.setString('desFabrica', usuario.desFabrica ?? '');
  await prefs.setString('profile', usuario.profile ?? '');

  print('gravou dados em preferences');
}
