//
//
//
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
Future<void> gravarPreferenceToken(String token, String userController) async {
  //
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('token', token);
  await prefs.setString('userLogin', userController);
}
