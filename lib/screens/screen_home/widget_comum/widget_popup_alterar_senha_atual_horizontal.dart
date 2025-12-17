//
//
//----------------------------------------------------------
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_senha_usuario_atual.dart';
import 'package:nexel/screens/screen_home/controller/controller_home.dart';
import 'package:nexel/utils/funcao_validar_senha_forte.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_password.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//----------------------------------------------------------
void popupAtualizarSenhaUsuarioAtual(BuildContext context) {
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
            (MediaQuery.of(context).size.width < 880 ? 0.9 : 0.4),
        height: 340,
        margin: EdgeInsets.all(20),
        child: StatefulBuilder(
          builder: (context, setState) {
            return GetBuilder<ControllerHome>(
              id: 'parametroSenha',
              builder: (ctl) => ListView(
                children: [
                  TextoSimples(texto: 't_137'.tr, tamanho: 14, bold: true),
                  SizedBox(height: 10),
                  Divider(height: 1),
                  SizedBox(height: 20),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 200,
                              child: TextoSimples(texto: 't_038'.tr, tamanho: 14),
                            ),
                            Expanded(
                              child: EntradaDadosPassword(
                                controllerPassword: ctl.controllerSenhaAtual,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            SizedBox(
                              width: 200,
                              child: TextoSimples(texto: 't_039'.tr, tamanho: 14),
                            ),
                            Expanded(
                              child: EntradaDadosPassword(
                                controllerPassword: ctl.controllerSenhaNova,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            SizedBox(
                              width: 200,
                              child: TextoSimples(texto: 't_040'.tr, tamanho: 14),
                            ),
                            Expanded(
                              child: EntradaDadosPassword(
                                controllerPassword: ctl.controllerSenhaConfirmacao,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(height: 1),
                  SizedBox(height: 10),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //
                      customElevatedButton(
                        funcao: () {
                          Get.back();
                        },
                        texto: 't_009'.tr,
                      ),
                      //
                      customElevatedButton(
                        funcao: () async {
                          if (ctl.controllerSenhaNova.text.isEmpty ||
                              ctl.controllerSenhaAtual.text.isEmpty ||
                              ctl.controllerSenhaConfirmacao.text.isEmpty) {
                            await awesomeWarning(context, 't_012'.tr);
                            return;
                          }

                          if (ctl.controllerSenhaNova.text != ctl.controllerSenhaConfirmacao.text) {
                            await awesomeWarning(context, 't_041'.tr);
                            return;
                          }

                          if( isStrongPassword(password: ctl.controllerSenhaNova.text ) == false ){
                            await awesomeWarning(context, 't_155'.tr);
                            return;
                          }

                          //
                          final senhaAtualCriptografada = sha256
                              .convert(utf8.encode(ctl.controllerSenhaAtual.text.trim()))
                              .toString();

                          //
                          final senhaNovaCriptografada = sha256
                              .convert(utf8.encode(ctl.controllerSenhaNova.text.trim()))
                              .toString();

                          // enviar para api
                          String resposta = await postAtualizarSenhaUsuarioAtual(
                            senhaAtualCriptografada,
                            senhaNovaCriptografada,
                          );

                          print('resposta [$resposta]');

                          if (resposta != '') {
                            // ignore: use_build_context_synchronously
                            await awesomeWarning(context, 't_042'.tr);
                          } else {
                            // ignore: use_build_context_synchronously
                            await awesomeWarning(context, 't_043'.tr);
                            Get.back();
                          }
                        },
                        texto: 't_008'.tr,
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
