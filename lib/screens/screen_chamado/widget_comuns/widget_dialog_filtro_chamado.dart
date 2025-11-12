
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_lista_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
Future<void> abrirDialogFiltroStatus(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Colors.white,
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 600, // largura máxima
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: GetBuilder<ControllerListaChamado>(
                id: 'listaFiltros',
                builder: (ctl) => Column(
                  children: [

                    // titulo
                    Container(
                      width: double.infinity,
                      color: Globais.corAppBar,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextoSimples(
                          texto: 't_118'.tr,
                          tamanho: 14,
                          bold: false,
                          cor: Colors.white,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        SizedBox(width: 10),
                        SizedBox(width: 20, height: 20),
                        Checkbox(
                          value: ctl.statusTodos,
                          onChanged: (valor) {
                            ctl.statusTodos = valor ?? false;
                            ctl.atualizarTodosStatus();
                          },
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 10, 104, 1),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusCreated,
                          onChanged: (valor) {
                            ctl.statusCreated = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusCreated = !ctl.statusCreated;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_119'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 61, 150, 233),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusAccepted,
                          onChanged: (valor) {
                            ctl.statusAccepted = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusAccepted = !ctl.statusAccepted;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_120'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 28, 245, 9),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusWorking,
                          onChanged: (valor) {
                            ctl.statusWorking = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusWorking = !ctl.statusWorking;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_121'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 8, 11, 230),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusResolved,
                          onChanged: (valor) {
                            ctl.statusResolved = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusResolved = !ctl.statusResolved;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_122'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 240, 96, 13),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusNotAsnwered,
                          onChanged: (valor) {
                            ctl.statusNotAsnwered = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusNotAsnwered = !ctl.statusNotAsnwered;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_123'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 189, 189, 189),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusCanceled,
                          onChanged: (valor) {
                            ctl.statusCanceled = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusCanceled = !ctl.statusCanceled;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_124'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 189, 189, 189),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusCanceledUser,
                          onChanged: (valor) {
                            ctl.statusCanceledUser = valor ?? false;
                            ctl.update(['listaFiltros']);
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusCanceledUser = !ctl.statusCanceledUser;
                            ctl.update(['listaFiltros']);
                          },
                          child: TextoSimples(texto: 't_125'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Divider(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () => Get.back(),
                          style: ButtonStyle(
                            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                            ),
                            backgroundColor: WidgetStateProperty.all(Globais.corAppBar),
                            foregroundColor: WidgetStateProperty.all(
                              const Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                          child: Text('t_009'.tr, style: TextStyle(fontSize: 16)),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            await Get.find<ControllerListaChamado>().aplicarFiltroListaChamados();
                            Get.back();
                          },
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
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
