//
//
//----------------------------------------------------------
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/awesome_warning.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_senha_usuario.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//----------------------------------------------------------
void popupConfigurarSenha(BuildContext context) {

  //
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(5),
      child: Container(
        width:
            MediaQuery.of(context).size.width *
            (MediaQuery.of(context).size.width < 400 ? 0.9 : 0.4),
        height: 300,
        margin: EdgeInsets.all(20),
        child: StatefulBuilder(
          builder: (context, setState) {
            return GetBuilder<ControllerCadastroUsuario>(
              id: 'parametroSenha',
              builder: (ctl) => Column(
                children: [
                  TextoSimples(texto: 't_137', tamanho: 14, bold: true),
                  SizedBox(height: 10),
                  Divider(height: 1),
                  Expanded(
                    child: Row(
                      children: [
                        SizedBox(width: 150, child: TextoSimples(texto: 't_039'.tr, tamanho: 14)),
                        Expanded(
                          child: EntradaDadosPassword(controllerPassword: ctl.controllerSenhaNova),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1),
                  SizedBox(height: 10),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          Get.back();
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                          ),
                          backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
                          foregroundColor: MaterialStateProperty.all(Colors.white),
                        ),
                        child: Text('t_009'.tr, style: TextStyle(fontSize: 16)),
                      ),
                      ElevatedButton(
                        onPressed: () async {

                          print('entrou aqui');
                          
                          if( ctl.controllerSenhaNova.text.isEmpty ){
                            await awesomeWarning(context, 't_012'.tr);
                            return;
                          }
                          
                          //
                          final senhaCriptografada = sha256
                              .convert(utf8.encode(ctl.controllerSenhaNova.text.trim()))
                              .toString();

                          String resposta = await postAtualizarSenhaUsuario(
                            ctl.usuarioSelecionadoCodRecord,
                            senhaCriptografada,
                          );

                          if (resposta != 'erro') {
                            // ignore: use_build_context_synchronously
                            await awesomeWarning(context, 't_043'.tr);
                            Get.back();
                          } else {
                            // ignore: use_build_context_synchronously
                            await awesomeWarning(context, 't_042'.tr);
                          }
                          //
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                          ),
                          backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
                          foregroundColor: MaterialStateProperty.all(Colors.white),
                        ),
                        child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    ),
  );
}
