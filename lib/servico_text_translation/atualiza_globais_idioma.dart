//
//
//
//
import 'package:nexel/preferences/preferences_update_language.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
Future<void> atualizarGlobaisIdioma() async {
  //
  try {
    //
    for (var idioma in Globais.listaIdiomas) {
      //
      if (idioma.valLanguageCode == Globais.idiomaLanguageCode &&
          idioma.valCountryCode == Globais.idiomaCountryCode) {
        //
        print('entrou aqui para atualizar');
        Globais.idiomaDescricao = idioma.desName;
        Globais.idiomaLanguageCode = idioma.valLanguageCode;
        Globais.idiomaCountryCode = idioma.valCountryCode;
        Globais.idiomaPicture = idioma.valPicture;
        Globais.idiomaSelecionado = '${idioma.valLanguageCode}_${idioma.valCountryCode}';

        // atualiza preferences
        updatePreferenceLanguage();
        //
        return;
      }
    }

    //
  } catch (exception) {
    print(exception.toString());
  }
  //
}
