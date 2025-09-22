//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/preferences/preferences_update_language.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class BandeiraIdiomas extends StatelessWidget {
  const BandeiraIdiomas({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            dialogSelecionarIdioma(context);
          },
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Globais.iconeBandeiraSelecionada),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }
}

//
//
//
void dialogSelecionarIdioma(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setStateDialog) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                height: 250,
                child: Column(
                  children: [
                    //
                    TextoSimples(texto: 't_027'.tr, tamanho: 20),

                    //
                    SizedBox(height: 20),

                    //
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            updateLanguage(2);
                            setStateDialog(() {
                              Globais.nomeLinguagemSelecionada =
                                  Globais.linguagens[2]['name'];
                            });
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  'lib/assets/icone-bandeira-espanha.png',
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                        ),
                        Container(width: 10),
                        GestureDetector(
                          onTap: () {
                            updateLanguage(1);
                            setStateDialog(() {
                              Globais.nomeLinguagemSelecionada =
                                  Globais.linguagens[1]['name'];
                            });
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  'lib/assets/icone-bandeira-inglaterra.png',
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                        ),
                        Container(width: 10),
                        GestureDetector(
                          onTap: () {
                            updateLanguage(0);
                            setStateDialog(() {
                              Globais.nomeLinguagemSelecionada =
                                  Globais.linguagens[0]['name'];
                            });
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  'lib/assets/icone-bandeira-brasil.png',
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    //
                    SizedBox(height: 20),

                    //
                    TextoSimples(texto: 't_028'.tr, tamanho: 16),

                    //
                    SizedBox(height: 10),

                    //
                    TextoSimples(
                      texto: Globais.nomeLinguagemSelecionada,
                      tamanho: 20,
                      cor: Colors.green,
                    ),

                    //
                    SizedBox(height: 20),

                    //
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: TextoSimples(texto: 't_008'.tr, tamanho: 16),
                    ),

                    //
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
