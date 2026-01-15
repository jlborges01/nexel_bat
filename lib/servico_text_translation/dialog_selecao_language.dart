//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/servico_text_translation/atualizar_locale.dart';
import 'package:nexel/servico_text_translation/controller/controller_idiomas.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_mensagem_gerando_lista.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
void dialogSelecionarIdioma(BuildContext context) {
  //
  //
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setStateDialog) {
          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                height: 350,
                width: 300,
                child: GetBuilder<ControllerIdiomas>(
                  init: ControllerIdiomas(),
                  builder: (ctl) => Padding(
                    padding: EdgeInsets.only(left: 10.0, right: 10.0),
                    child: ctl.carregandoLista
                        ? mensagemAguardeGerandoLista()
                        : ListView(
                            children: [
                              Center(
                                child: SizedBox(
                                  height: 200,
                                  child: ListView.separated(
                                    itemCount: ctl.listaIdiomas.length,
                                    separatorBuilder: (_, _) => SizedBox(width: 20),
                                    itemBuilder: (context, index) {
                                      var idiomas = ctl.listaIdiomas[index];
                                      return GestureDetector(
                                        onTap: () {
                                          ctl.atualizaIdiomaSelecionado(idiomas.codRecord);
                                        },
                                        child: Card(
                                          color: Colors.white,
                                          child: SizedBox(
                                            height: 40,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                SizedBox(width: 15,),
                                                //
                                                TextoSimples(
                                                  texto: '${idiomas.valLanguageCode} - ${idiomas.valCountryCode}',
                                                  tamanho: 16,
                                                ),
                                                SizedBox(width: 10),
                                                TextoSimples(
                                                  texto: idiomas.desName,
                                                  tamanho: 16,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: 15),
                              Center(
                                child: TextoSimples(texto: ctl.selecionadoDesName, tamanho: 20),
                              ),
                              SizedBox(height: 10),
                              // Botão Entrar
                              ElevatedButton(
                                onPressed: () {
                                  atualizarLocale();
                                  Get.back();
                                },
                                style: ButtonStyle(
                                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                  backgroundColor: WidgetStateProperty.all(Globais.corAppBar),
                                  foregroundColor: WidgetStateProperty.all(
                                    const Color.fromARGB(255, 255, 255, 255),
                                  ),
                                ),
                                child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
