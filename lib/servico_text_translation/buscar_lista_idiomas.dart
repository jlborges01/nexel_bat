//
//
//
//
import 'dart:convert';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_idiomas.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
Future<void> buscarListaIdiomas() async {
  //
  try {
    //
    Globais.listaIdiomas.clear();

    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice, //
      "ipDevice": usuario.ipDevice,
    };

    //
    // monta a url
    String url = '/nexel/languages';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend, //
      url,
      usuario.token ?? '',
      false,
    );

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novas notificaçoes');
    }

    List<dynamic> jsonIdioma = json.decode(respostaServidor);

    for (int x = 0; x < jsonIdioma.length; x++) {
      //
      ModelIdiomas idioma = ModelIdiomas();
      idioma.codRecord = jsonIdioma[x]['cod_record'];
      idioma.desName = jsonIdioma[x]['des_name'];
      idioma.valPicture = base64Decode(jsonIdioma[x]['val_picture']);
      idioma.valLanguageCode = jsonIdioma[x]['val_language_code'];
      idioma.valCountryCode = jsonIdioma[x]['val_country_code'];
      idioma.valIdioma = jsonIdioma[x]['val_idioma'];
      //
      Globais.listaIdiomas.add(idioma);
      //
    }

    //
  } catch (e) {
    print('erro buscarListaIdiomas(): $e');
  }
  //
  //
}
