//
//
//----------------------------------------------------------
// ignore_for_file: use_build_context_synchronously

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

double tamanhoFonte = 14.0;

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
            SizedBox(
              width: 20,
              child: Checkbox(
                value: ctl.usuarioSelecionadoAtivo,
                onChanged: (bool? novoValor) {
                  ctl.usuarioSelecionadoAtivo = novoValor ?? false;
                  ctl.update(['cabecalhoUsuarioSelecionado']);
                },
              ),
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
                  child: Icon(Icons.edit,color: Colors.black,),
                ),
              ),
            ],
          ),
        ),
        //
        SizedBox(height: 10),
        //
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 't_047'.tr, tamanho: 12)),
            dropDownFabrica(),
          ],
        ),
        //
        SizedBox(height: 10),
        //
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 't_065'.tr, tamanho: 12)),
            dropDownDepartamento(),
          ],
        ),
        //
        SizedBox(height: 10),
        //
        Row(
          children: [
            SizedBox(width: 80, child: TextoSimples(texto: 't_066'.tr, tamanho: 12)),
            dropDownWorkcenter(),
          ],
        ),
        //
        SizedBox(height: 20),
        //
        SizedBox(
          width: 250,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (ctl.indexUsuarioSelecionado != -1) {
                String resposta = await ctl.salvarAlteracaoCabecalho();
                if (resposta == 'sucesso') {
                  awesomeWarning(context, 't_023'.tr);
                } else {
                  awesomeWarning(context, 'erro ao atualizar cadastro usuario');
                }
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
            if (ctl.usuarioPodeAlterarConfiguracaoFabrica == true &&
                ctl.indexUsuarioSelecionado != -1) {
              await ctl.buscaListaParametros();
              popupConfigurarFabrica(context);
            }
          },
          child: Row(
            children: [
              Icon(
                Icons.factory,
                size: 40,
                color: ctl.usuarioPodeAlterarConfiguracaoFabrica ? Colors.black : Colors.black12,
              ),
              SizedBox(width: 20),
              TextoSimples(
                texto: 't_135'.tr,
                tamanho: 17,
                cor: ctl.usuarioPodeAlterarConfiguracaoFabrica ? Colors.black : Colors.black12,
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            if (ctl.usuarioPodeAlterarConfiguracaoMenu == true &&
                ctl.indexUsuarioSelecionado != -1) {
              popupConfigurarMenu(context);
            }
          },
          child: Row(
            children: [
              Icon(
                Icons.menu,
                size: 40,
                color: ctl.usuarioPodeAlterarConfiguracaoMenu ? Colors.black : Colors.black12,
              ),
              SizedBox(width: 20),
              TextoSimples(
                texto: 't_136'.tr,
                tamanho: 17,
                cor: ctl.usuarioPodeAlterarConfiguracaoMenu ? Colors.black : Colors.black12,
              ),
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
              Icon(Icons.pan_tool_sharp, size: 40, color: Colors.black,),
              SizedBox(width: 20),
              TextoSimples(texto: 't_172'.tr, tamanho: 17),
            ],
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {

            if (ctl.usuarioPodeAlterarConfiguracaoGerais == true &&
                ctl.indexUsuarioSelecionado != -1) {
              popupConfigurarGerais(context);
            }
          },
          child: Row(
            children: [
              Icon(
                Icons.public,
                size: 40,
                color: ctl.usuarioPodeAlterarConfiguracaoGerais ? Colors.black : Colors.black12,
              ),
              SizedBox(width: 20),
              TextoSimples(
                texto: 't_176'.tr,
                tamanho: 17,
                cor: ctl.usuarioPodeAlterarConfiguracaoGerais ? Colors.black : Colors.black12,
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    ),
  );
}

//
//
//----------------------------------------------
Widget dropDownFabrica() {
  return Expanded(
    child: GetBuilder<ControllerCadastroUsuario>(
      id: 'dropDownFabrica',
      builder: (ctl) => Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey, width: 0.3),
          borderRadius: BorderRadius.circular(5),
        ),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
        child: DropdownButton<String>(
          isExpanded: true,
          value: ctl.listaFabrica.any((item) => item.value == ctl.codRecordFabricaSelecionada)
              ? ctl.codRecordFabricaSelecionada
              : null,
          items: ctl.listaFabrica,
          onChanged: (String? newValue) {
            ctl.codRecordFabricaSelecionada = newValue;
            ctl.update(['dropDownFabrica']);
            ctl.atualizarListaDepartamento();
          },
          style: TextStyle(color: Colors.black, fontSize: tamanhoFonte, fontFamily: 'Roboto-Light'),
          dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
          hint: TextoSimples(texto: '', tamanho: tamanhoFonte),
          // Optional hint text
          underline: SizedBox(),
        ),
      ),
    ),
  );
}

//
//
//----------------------------------------------
Widget dropDownDepartamento() {
  return Expanded(
    child: GetBuilder<ControllerCadastroUsuario>(
      id: 'dropDownDepartamento',
      builder: (ctl) => Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey, width: 0.3),
          borderRadius: BorderRadius.circular(5),
        ),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
        child: DropdownButton<String>(
          isExpanded: true,
          value:
              ctl.listaDepartamento.any(
                (item) => item.value == ctl.codRecordDepartamentoSelecionado,
              )
              ? ctl.codRecordDepartamentoSelecionado
              : null,
          items: ctl.listaDepartamento,
          onChanged: (String? newValue) {
            ctl.codRecordDepartamentoSelecionado = newValue;
            ctl.update(['dropDownDepartamento']);
            ctl.atualizarListaWorkcenter();
          },
          style: TextStyle(color: Colors.black, fontSize: tamanhoFonte, fontFamily: 'Roboto-Light'),
          dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
          hint: TextoSimples(texto: '', tamanho: tamanhoFonte),
          // Optional hint text
          underline: SizedBox(),
        ),
      ),
    ),
  );
}

//
//
//----------------------------------------------
Widget dropDownWorkcenter() {
  return Expanded(
    child: GetBuilder<ControllerCadastroUsuario>(
      id: 'dropDownWorkcenter',
      builder: (ctl) => Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey, width: 0.3),
          borderRadius: BorderRadius.circular(5),
        ),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
        child: DropdownButton<String>(
          isExpanded: true,
          value: ctl.listaWorkcenter.any((item) => item.value == ctl.codRecordWorkcenterSelecionado)
              ? ctl.codRecordWorkcenterSelecionado
              : null,
          items: ctl.listaWorkcenter,
          onChanged: (String? newValue) {
            ctl.codRecordWorkcenterSelecionado = newValue;
            ctl.update(['dropDownWorkcenter']);
          },
          style: TextStyle(color: Colors.black, fontSize: tamanhoFonte, fontFamily: 'Roboto-Light'),
          dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
          hint: TextoSimples(texto: '', tamanho: tamanhoFonte),
          // Optional hint text
          underline: SizedBox(),
        ),
      ),
    ),
  );
}
