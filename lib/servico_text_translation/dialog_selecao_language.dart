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
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                height: 350,
                width: 300,
                child: GetBuilder<ControllerIdiomas>(
                  init: ControllerIdiomas(),
                  builder: (ctl) => Padding(
                    padding: EdgeInsets.only(left: 20.0, right: 20.0),
                    child: ctl.carregandoLista
                        ? mensagemAguardeGerandoLista()
                        : ListView(
                            children: [
                              SizedBox(height: 20),
                              Center(
                                child: SizedBox(
                                  width: 250,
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
                                          elevation: 4,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height: 43,
                                                width: 60,
                                                child: Image.memory(
                                                  idiomas.valPicture,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              TextoSimples(
                                                texto: idiomas.desName,
                                                tamanho: 16,
                                              ),
                                            ],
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
