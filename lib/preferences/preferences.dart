//
//
//
//
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_salvar_valor.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
//
Future<void> buscarPreferencias() async {
  //
  try {
    //
    final prefs = await SharedPreferences.getInstance();

    await salvarPreferencesIpServidor('ipServidor', '10.42.34.186');

    usuario.token = prefs.getString('token') ?? '';
    usuario.codRecord = prefs.getString('codRecordUser') ?? '';
    usuario.userLogin = prefs.getString('userLogin') ?? '';
    usuario.email = prefs.getString('email') ?? '';
    usuario.nomeUsuario = prefs.getString('nomeUsuario') ?? '';
    usuario.ipServidor = prefs.getString('ipServidor') ?? '10.42.34.186';
    usuario.codRecordFabrica = prefs.getString('codRecordFabrica') ?? '';
    usuario.codFabrica = prefs.getString('codFabrica') ?? '';
    usuario.desFabrica = prefs.getString('desFabrica') ?? '';
    usuario.profile = prefs.getString('profile') ?? '';

    Globais.idiomaLanguageCode = prefs.getString('language_code') ?? 'pt';
    Globais.idiomaCountryCode = prefs.getString('country_code') ?? 'BR';
    Globais.idiomaSelecionado = prefs.getString('idioma') ?? '';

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
    print('language_code = [${Globais.idiomaLanguageCode}]');
    print('country_code  = [${Globais.idiomaCountryCode}]');
    print('idioma        = [${Globais.idiomaSelecionado}]');
    print('======================================');

    //
    //
    /*
    if (Globais.idiomaLanguageCode == '' || Globais.idiomaLanguageCode == 'en') {
      Globais.iconeBandeiraSelecionada = Globais.linguagens[1]['image'];
    } else {
      if (Globais.idiomaGravadoA == 'pt') {
        Globais.iconeBandeiraSelecionada = Globais.linguagens[0]['image'];
      } else {
        Globais.iconeBandeiraSelecionada = Globais.linguagens[2]['image'];
      }
    }
    */
    //
    //
  } catch (e) {
    print('erro ao buscar preferencias [$e]');
  }
  //
  //
}
