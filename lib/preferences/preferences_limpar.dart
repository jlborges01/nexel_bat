//
//
//
import 'package:nexel/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
Future<void> limparPreferences() async {
  //
  final prefs = await SharedPreferences.getInstance();

  ///await prefs.clear();
  await prefs.setString('token', '');
  await prefs.setString('userRole', '');
  await prefs.setString('userController', '');
  await prefs.setString('codRecord', '');
  await prefs.setString('nomeUsuario', '');
  await prefs.setString('codRecordFabrica', '');
  await prefs.setString('codFabrica', '');
  await prefs.setString('desFabrica', '');

  usuario.token = '';
  usuario.codRecord = '';
  //usuario.userLogin = '';
  usuario.email = '';
  usuario.nomeUsuario = '';
  usuario.codRecordFabrica = '';
  usuario.codFabrica = '';
  usuario.desFabrica = '';
}
