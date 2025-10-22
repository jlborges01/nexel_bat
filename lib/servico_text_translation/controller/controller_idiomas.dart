//
//
//
//
import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:nexel/models/model_idiomas.dart';
import 'package:nexel/preferences/preferences_update_language.dart';
import 'package:nexel/servico_text_translation/atualizar_locale.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerIdiomas extends GetxController {

  static ControllerIdiomas get to => Get.find<ControllerIdiomas>();

  List<ModelIdiomas> listaIdiomas = [];
  String selecionadoDesName = '';
  String selecionadoValIdioma = '';
  String selecionadoValLanguageCode = '';
  String selecionadoValCountryCode = '';
  Uint8List selecionadoPicture = Uint8List(0);
  bool carregandoLista = true;
  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    carregandoLista = true;
    listaIdiomas.clear();
    listaIdiomas.addAll(Globais.listaIdiomas);
    carregandoLista = false;
    update();
  }

  //
  //
  //
  @override
  void onClose() {
    print('onClose');
    super.onClose();
  }

  //
  //
  //
  void atualizaIdiomaSelecionado(String codRecordSelecionado) {

    try {

      for (var idioma in listaIdiomas) {

        if (idioma.codRecord == codRecordSelecionado) {
          selecionadoDesName = idioma.desName;
          selecionadoValLanguageCode = idioma.valLanguageCode;
          selecionadoValCountryCode = idioma.valCountryCode;
          selecionadoValIdioma = idioma.valIdioma;
          selecionadoPicture = idioma.valPicture;

          Globais.idiomaDescricao = idioma.desName;
          Globais.idiomaLanguageCode = idioma.valLanguageCode;
          Globais.idiomaCountryCode = idioma.valCountryCode;
          Globais.idiomaPicture = idioma.valPicture;
          Globais.idiomaSelecionado = idioma.valIdioma;

          updatePreferenceLanguage();

          update();

          atualizarLocale();

          return;

        }
      }
    } catch (exception) {
      print(exception.toString());
    }
  }

  //
}
