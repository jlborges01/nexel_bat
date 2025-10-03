//
//
//
//
//
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configurar_telas/controller/controller_configurar_chat_direto.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
//
class ScreenConfigurarChatDireto extends StatefulWidget {
  const ScreenConfigurarChatDireto({super.key});

  @override
  State<ScreenConfigurarChatDireto> createState() => _ScreenConfigurarChatDiretoState();
}

//
//
//
//
class _ScreenConfigurarChatDiretoState extends State<ScreenConfigurarChatDireto> {
  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerConfigurarChatDireto>(
      init: ControllerConfigurarChatDireto(),
      builder: (ctl) => Scaffold(
        backgroundColor: ctl.corBackgroundTela,
        appBar: appBar(),
        body: ListView(
          children: [
            //
            Container(
              color: Colors.white,
              height: 70,
              child: Padding(
                padding: EdgeInsets.only(left: 10.0),
                child: Row(
                  children: [
                    OutlinedButton(
                      onPressed: () => openColorPickerBackgroundTela(),
                      child: Text('t_099'.tr, style: TextStyle(fontSize: 16, color: Colors.black)),
                    ),
                    SizedBox(width: 20),
                    IconButton(
                      icon: const Icon(Icons.save),
                      color: ctl.habilitarSalvarConfiguracao
                          ? Color.fromARGB(255, 0, 0, 0)
                          : Color.fromARGB(255, 207, 207, 207),
                      onPressed: () => ctl.salvarConfiguracaoTelaChatDireto(),
                      iconSize: 50,
                    ),
                  ],
                ),
              ),
            ),
            Divider(height: 2),
            //
            SizedBox(height: 30),
            //
            // mensagem enviada
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  //
                  GestureDetector(
                    onTap: () => openDialogMensagemEnviada(),
                    child: Container(
                      padding: EdgeInsets.only(top: 10.0, left: 10.0),
                      width: 250,
                      height: 100,
                      child: Card(
                        elevation: 3,
                        color: ctl.corBackgroundMensagemEnviada,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            't_097'.tr,
                            style: TextStyle(
                              fontSize: ctl.tamanhoFonteMensagemEnviada,
                              color: ctl.corLetraMensagemEnviada,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  //
                ],
              ),
            ),
            //
            SizedBox(height: 30),
            //
            // mensagem recebida
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //
                  GestureDetector(
                    onTap: () => openDialogMensagemRecebida(),
                    child: Container(
                      padding: EdgeInsets.only(top: 10.0, left: 10.0),
                      width: 250,
                      height: 100,
                      child: Card(
                        elevation: 3,
                        color: ctl.corBackgroundMensagemRecebida,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            't_098'.tr,
                            style: TextStyle(
                              fontSize: ctl.tamanhoFonteMensagemRecebida,
                              color: ctl.corLetraMensagemRecebida,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  //
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_096'.tr, tamanho: 18, cor: Colors.white),
      backgroundColor: Globais.corAppBar,
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
  //
  void openDialogMensagemEnviada() {
    //
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_100'.tr),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 200,
                  width: 300,
                  padding: EdgeInsets.only(left: 10.0, right: 10.0),
                  color: ctl.corBackgroundTela,
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.only(top: 10.0, left: 10.0),
                      width: 250,
                      height: 100,
                      child: Card(
                        elevation: 3,
                        color: ctl.corBackgroundMensagemEnviada,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            't_097'.tr,
                            style: TextStyle(
                              fontSize: ctl.tamanhoFonteMensagemEnviada,
                              color: ctl.corLetraMensagemEnviada,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: () => openColorPickerBackgroundMensagemEnviada(),
                    child: Text('t_102'.tr, style: TextStyle(fontSize: 16, color: Colors.black)),
                  ),
                ),
                SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: () => openColorPickerLetraMensagemEnviada(),
                    child: Text('t_103'.tr, style: TextStyle(fontSize: 16, color: Colors.black)),
                  ),
                ),
                SizedBox(height: 20),
                Text('t_104'.tr),
                Slider(
                  value: ctl.tamanhoFonteMensagemEnviada,
                  min: 12.0,
                  max: 25.0,
                  divisions: 10,
                  label: ctl.tamanhoFonteMensagemEnviada.toStringAsFixed(0),
                  onChanged: (novoValor) {
                    ctl.atualizaTamanhoLetraMensagemEnviada(novoValor);
                  },
                ),
              ],
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
    //
  }

  //
  //
  //
  void openDialogMensagemRecebida() {
    //
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_101'.tr),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 200,
                  width: 300,
                  padding: EdgeInsets.only(left: 10.0, right: 10.0),
                  color: ctl.corBackgroundTela,
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.only(top: 10.0, left: 10.0),
                      width: 250,
                      height: 100,
                      child: Card(
                        elevation: 3,
                        color: ctl.corBackgroundMensagemRecebida,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            't_097'.tr,
                            style: TextStyle(
                              fontSize: ctl.tamanhoFonteMensagemRecebida,
                              color: ctl.corLetraMensagemRecebida,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: () => openColorPickerBackgroundMensagemRecebida(),
                    child: Text('t_102'.tr, style: TextStyle(fontSize: 16, color: Colors.black)),
                  ),
                ),
                SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: () => openColorPickerLetraMensagemRecebida(),
                    child: Text('t_103'.tr, style: TextStyle(fontSize: 16, color: Colors.black)),
                  ),
                ),
                SizedBox(height: 20),
                Text('t_104'.tr),
                Slider(
                  value: ctl.tamanhoFonteMensagemRecebida,
                  min: 12.0,
                  max: 25.0,
                  divisions: 10,
                  label: ctl.tamanhoFonteMensagemRecebida.toStringAsFixed(0),
                  onChanged: (novoValor) {
                    ctl.atualizaTamanhoLetraMensagemRecebida(novoValor);
                  },
                ),
              ],
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
    //
  }

  //
  //
  //
  void openColorPickerBackgroundTela() {
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_105'.tr),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: ctl.corBackgroundTela,
                onColorChanged: (color) {
                  ctl.atualizaCorBackgroundTela(color);
                },
                // ignore: deprecated_member_use
                showLabel: true,
                pickerAreaHeightPercent: 0.8,
              ),
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  //
  //
  //
  void openColorPickerBackgroundMensagemEnviada() {
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_105'.tr),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: ctl.corBackgroundMensagemEnviada,
                onColorChanged: (color) {
                  ctl.atualizaCorBackgroundMensagemEnviada(color);
                },
                // ignore: deprecated_member_use
                showLabel: true,
                pickerAreaHeightPercent: 0.8,
              ),
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  //
  //
  //
  void openColorPickerLetraMensagemEnviada() {
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_105'.tr),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: ctl.corLetraMensagemEnviada,
                onColorChanged: (color) {
                  ctl.atualizaCorLetraMensagemEnviada(color);
                },
                // ignore: deprecated_member_use
                showLabel: true,
                pickerAreaHeightPercent: 0.8,
              ),
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  //
  //
  //
  void openColorPickerBackgroundMensagemRecebida() {
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_105'.tr),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: ctl.corBackgroundMensagemRecebida,
                onColorChanged: (color) {
                  ctl.atualizaCorBackgroundMensagemRecebida(color);
                },
                // ignore: deprecated_member_use
                showLabel: true,
                pickerAreaHeightPercent: 0.8,
              ),
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  //
  //
  //
  void openColorPickerLetraMensagemRecebida() {
    showDialog(
      context: context,
      builder: (context) {
        return GetBuilder<ControllerConfigurarChatDireto>(
          builder: (ctl) => AlertDialog(
            title: Text('t_105'.tr),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: ctl.corLetraMensagemRecebida,
                onColorChanged: (color) {
                  ctl.atualizaCorLetraMensagemRecebida(color);
                },
                // ignore: deprecated_member_use
                showLabel: true,
                pickerAreaHeightPercent: 0.8,
              ),
            ),
            actions: [
              OutlinedButton(
                child: Text('t_008'.tr),
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  //
  //
  //
}
