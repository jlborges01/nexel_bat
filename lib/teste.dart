//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/servico_text_translation/controller/controller_idiomas.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class Teste extends StatelessWidget {
  const Teste({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Gauge com Múltiplos Ranges')),
        body: GetBuilder<ControllerIdiomas>(
          init: ControllerIdiomas(),
          builder: (ctl) => Padding(
            padding: EdgeInsets.only(left: 20.0, right: 20.0),
            child: ListView(
              children: [
                SizedBox(height: 20),
                Center(
                  child: SizedBox(
                    width: 200,
                    height: 70,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: ctl.listaIdiomas.length,
                      separatorBuilder: (_, _) => SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        var idiomas = ctl.listaIdiomas[index];
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                ctl.atualizaIdiomaSelecionado(idiomas.codRecord);
                              },
                              child: Card(
                                elevation: 4,
                                child: SizedBox(
                                  height: 43,
                                  width: 60,
                                  child: Image.memory(idiomas.valPicture, fit: BoxFit.cover),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Center(child: TextoSimples(texto: ctl.selecionadoDesName, tamanho: 20)),
                SizedBox(height: 30),
                // Botão Entrar
                ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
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
    );
  }
}
