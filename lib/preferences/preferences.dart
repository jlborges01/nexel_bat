//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
Future<void> buscarPreferencias() async {
  //
  try {
    //
    final prefs = await SharedPreferences.getInstance();

    usuario.token = prefs.getString('token') ?? '';
    usuario.codRecord = prefs.getString('codRecordUser') ?? '';
    usuario.userLogin = prefs.getString('userLogin') ?? '';
    usuario.email = prefs.getString('email') ?? '';
    usuario.nomeUsuario = prefs.getString('nomeUsuario') ?? '';
    usuario.ipServidor = prefs.getString('ipServidor') ?? '';
    usuario.codRecordFabrica = prefs.getString('codRecordFabrica') ?? '';
    usuario.codFabrica = prefs.getString('codFabrica') ?? '';
    usuario.desFabrica = prefs.getString('desFabrica') ?? '';
    usuario.profile = prefs.getString('profile') ?? '';

    Globais.idiomaGravadoA = prefs.getString('idioma_a') ?? 'en';
    Globais.idiomaGravadoB = prefs.getString('idioma_b') ?? 'US';

    //
    print('===============================================');
    print('dados recuperados das preferencias ');
    print('===============================================');
    print('token         = [${usuario.token}]');
    print('codRecordUser = [${usuario.codRecord}]');
    print('userLogin     = [${usuario.userLogin}]');
    print('nomeUsuario   = [${usuario.nomeUsuario}]');
    print('ipServidor    = [${usuario.ipServidor}]');
    print('codRecordFabr = [${usuario.codRecordFabrica}]');
    print('codFabrica    = [${usuario.codFabrica}]');
    print('desFabrica    = [${usuario.desFabrica}]');
    print('profile       = [${usuario.profile}]');
    print('idioma_a      = [${Globais.idiomaGravadoA}]');
    print('idioma_b      = [${Globais.idiomaGravadoB}]');
    print('======================================');

    //
    //
    if (Globais.idiomaGravadoA == '' || Globais.idiomaGravadoA == 'en') {
      Globais.iconeBandeiraSelecionada = Globais.linguagens[1]['image'];
    } else {
      if (Globais.idiomaGravadoA == 'pt') {
        Globais.iconeBandeiraSelecionada = Globais.linguagens[0]['image'];
      } else {
        Globais.iconeBandeiraSelecionada = Globais.linguagens[2]['image'];
      }
    }

    //
    //
  } catch (e) {
    print('erro ao buscar preferencias [$e]');
  }
  //
  //
}

//
//
//
Future<void> salvarPreferencesIpServidor(String ipServidor) async {
  //
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ipServidor', ipServidor);

    usuario.ipServidor = ipServidor;
  } catch (e) {
    print('erro: [$e]');
  }
  //
}

//
//
//
// atualiza o idioma na tela... e também na base
// proxima vez que abrir.. já vai abrir com o idioma selecionado
// ignore: strict_top_level_inference
updateLanguage(int indexIdioma) async {
  //
  Locale locale = Globais.linguagens[indexIdioma]['locale'];

  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  prefs.setString('idioma_a', Globais.linguagens[indexIdioma]['idioma']);
  prefs.setString('idioma_b', Globais.linguagens[indexIdioma]['idiomab']);

  Globais.iconeBandeiraSelecionada = Globais.linguagens[indexIdioma]['image'];
  Globais.linguagemSelecionada = '$indexIdioma';

  //Get.back();
  Get.updateLocale(locale);
  //
}

//
//
//
void gravarPreferenceToken(String token, String userController) async {
  //
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('token', token);
  await prefs.setString('userLogin', userController);
}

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
