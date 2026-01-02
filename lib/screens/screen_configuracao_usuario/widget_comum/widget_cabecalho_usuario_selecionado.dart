//
//
//----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_popup_alterar_senha.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_popup_configurar_atendimento.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_popup_configurar_fabrica.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_popup_configurar_gerais.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_popup_configurar_menu.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_simples.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//----------------------------------------------------------
Widget cabecalhoUsuarioSelecionado(BuildContext context) {
  //
  return GetBuilder<ControllerCadastroUsuario>(
    id: 'cabecalhoUsuarioSelecionado',
    builder: (ctl) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        //
        SizedBox(height: 20),
        // nome
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 'login', tamanho: 12)),
            Expanded(
              child: SizedBox(
                height: 35,
                child: EntradaDadosSimples(controllerServidor: ctl.usuarioSelecionadoLogin),
              ),
            ),
          ],
        ),
        //
        SizedBox(height: 10),
        // nome
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 't_050'.tr, tamanho: 12)),
            Expanded(
              child: SizedBox(
                height: 35,
                child: EntradaDadosSimples(controllerServidor: ctl.usuarioSelecionadoNome),
              ),
            ),
          ],
        ),
        //
        SizedBox(height: 10),
        // email
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 't_051'.tr, tamanho: 12)),
            Expanded(
              child: SizedBox(
                height: 35,
                child: EntradaDadosSimples(controllerServidor: ctl.usuarioSelecionadoEmail),
              ),
            ),
          ],
        ),
        //
        SizedBox(height: 10),
        // active
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 't_052'.tr, tamanho: 12)),
            Checkbox(
              value: ctl.usuarioSelecionadoAtivo,
              onChanged: (bool? novoValor) {
                ctl.usuarioSelecionadoAtivo = novoValor ?? false;
                ctl.update(['cabecalhoUsuarioSelecionado']);
              },
            ),
          ],
        ),
        //
        SizedBox(height: 10),
        // password
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(width: 80, child: TextoSimples(texto: 't_002'.tr, tamanho: 12)),
              SizedBox(
                child: GestureDetector(
                  onTap: () {
                    if (ctl.indexUsuarioSelecionado != -1) {
                      ctl.controllerSenhaNova.text = '';
                      popupConfigurarSenha(context);
                    }
                  },
                  child: Icon(Icons.edit),
                ),
              ),
            ],
          ),
        ),
        //
        SizedBox(height: 20),
        SizedBox(
          width: 250,
          child: ElevatedButton.icon(
            onPressed: () {
              if (ctl.indexUsuarioSelecionado != -1) {
                ctl.salvarAlteracaoCabecalho();
                awesomeWarning(context, 't_023'.tr);
              }
            },
            icon: const Icon(Icons.save),
            label: Text('t_023'.tr),
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
              ),
              backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
              foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
        SizedBox(height: 10),
        Divider(height: 1),
        SizedBox(height: 10),
        GestureDetector(
          onTap: () async {
            if (ctl.indexUsuarioSelecionado != -1) {

              await ctl.buscaListaParametros();

              // ignore: use_build_context_synchronously
              popupConfigurarFabrica(context);
            }
          },
          child: Row(
            children: [
              Icon(Icons.factory, size: 40),
              SizedBox(width: 20),
              TextoSimples(texto: 't_135'.tr, tamanho: 17),
            ],
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            if (ctl.indexUsuarioSelecionado != -1) {
              popupConfigurarMenu(context);
            }
          },
          child: Row(
            children: [
              Icon(Icons.menu, size: 40),
              SizedBox(width: 20),
              TextoSimples(texto: 't_136'.tr, tamanho: 17),
            ],
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            if (ctl.indexUsuarioSelecionado != -1) {
              popupConfigurarAtendimento(context);
            }
          },
          child: Row(
            children: [
              Icon(Icons.pan_tool_sharp, size: 40),
              SizedBox(width: 20),
              TextoSimples(texto: 't_172'.tr, tamanho: 17),
            ],
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            if (ctl.indexUsuarioSelecionado != -1) {
              popupConfigurarGerais(context);
            }
          },
          child: Row(
            children: [
              Icon(Icons.public, size: 40),
              SizedBox(width: 20),
              TextoSimples(texto: 't_176'.tr, tamanho: 17),
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}
