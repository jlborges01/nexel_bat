//
//
//
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/teste_servidor.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences.dart';
import 'package:nexel/screens/screen_login.dart';
import 'package:nexel/widget_comum/bandeira_idiomas.dart';
import 'package:nexel/widget_comum/dialog_aguarde.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

//
//
//
class ScreenConfigurarServidor extends StatefulWidget {
  const ScreenConfigurarServidor({super.key});

  @override
  State<ScreenConfigurarServidor> createState() =>
      _ScreenConfigurarServidorState();
}

//
//
//
class _ScreenConfigurarServidorState extends State<ScreenConfigurarServidor> {
  //
  //
  final TextEditingController _controllerEnderecoServidor =
      TextEditingController(text: '10.116.133.245');

  //
  //
  @override
  void initState() {
    super.initState();
  }

  //
  //
  @override
  void dispose() {
    super.dispose();
  }

  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text('t_013'.tr), backgroundColor: Colors.white),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 60,
                    left: 20.0,
                    right: 20.0,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Column(
                      key: const ValueKey('manual'),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        //
                        BandeiraIdiomas(),

                        //
                        SizedBox(height: 70),

                        //
                        Image.asset('lib/assets/logo_nexel.png', height: 80),

                        //
                        SizedBox(height: 10),

                        //
                        Center(
                          child: TextoSimples(
                            texto: 't_013'.tr,
                            tamanho: 20,
                            bold: true,
                          ),
                        ),

                        //
                        SizedBox(height: 20),

                        //
                        Text(
                          't_022'.tr,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),

                        //
                        SizedBox(height: 20),

                        //
                        EntradaDadosSimples(
                          controllerServidor: _controllerEnderecoServidor,
                          textoHint: 'ex.: 10.112.123.101',
                          corPreenchimento: Colors.white,
                          iconeSufixo: Icon(Icons.add_business_sharp),
                        ),

                        //
                        SizedBox(height: 20),

                        //
                        ElevatedButton.icon(
                          onPressed: _salvarConfiguracao,
                          icon: const Icon(Icons.save),
                          label: Text('t_023'.tr),
                          style: ButtonStyle(
                            shape:
                                WidgetStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                            backgroundColor: WidgetStateProperty.all(
                              const Color(0xFF0062C3),
                            ),
                            foregroundColor: WidgetStateProperty.all(
                              const Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            final service = FlutterBackgroundService();

                            usuario.codRecord = '1234567890';

                            service.invoke('usuario', usuario.toJson());

                            return;
                          },
                          child: Text('teste'),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            final service = FlutterBackgroundService();

                            usuario.codRecord = '';

                            service.invoke('usuario', usuario.toJson());

                            return;
                          },
                          child: Text('teste 2'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  void _salvarConfiguracao() async {
    //
    final ipDigitado = _controllerEnderecoServidor.text.trim();

    //
    if (ipDigitado.isEmpty) {
      await AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        width: 500,
        headerAnimationLoop: false,
        animType: AnimType.rightSlide,
        showCloseIcon: true,
        closeIcon: const Icon(Icons.close_fullscreen_outlined),
        title: '',
        desc: 't_024'.tr,
        onDismissCallback: (type) {},
        btnOkOnPress: () {},
      ).show();
      //
      return;
    }

    //
    // dialog de aguarde
    mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_031'.tr);

    // chama a API para testar se o servidor existe ou não
    String respostaServidor = await chamarApiTesteServidor(ipDigitado);

    //
    if (respostaServidor == 'erro') {
      await AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        width: 500,
        headerAnimationLoop: false,
        animType: AnimType.rightSlide,
        showCloseIcon: true,
        closeIcon: const Icon(Icons.close_fullscreen_outlined),
        title: '',
        desc: 't_016'.tr,
        onDismissCallback: (type) {},
        btnOkOnPress: () {},
      ).show();
      //
      Get.back();
      return;
    }

    await salvarPreferencesIpServidor(ipDigitado);

    Get.back();

    //
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => ScreenLogin()),
    );
    //
  }

  //
}
