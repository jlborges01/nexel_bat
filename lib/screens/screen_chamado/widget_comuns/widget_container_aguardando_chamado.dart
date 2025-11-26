
//
//
//-----------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'package:get/get.dart';

//
//
//-----------------------------------------------
Widget containerAguardandoChamado(BuildContext context) {

  double margin = MediaQuery.of(context).size.width >= 880 ? 25.0 : 10.0;
  //
  return Container(
    decoration: boxDecorationBordaSombra(),
    margin: EdgeInsets.only(top: 50.0, left: margin, right: margin),
    padding: EdgeInsets.only(top: 20.0),
    width: MediaQuery.of(context).size.width < 880
        ? MediaQuery.of(context).size.width * 0.9
        : MediaQuery.of(context).size.width * 0.5,
    height: 350, //
    child: Column(
      children: [
        iconeAnimadoAguardando(context),
        //
        SizedBox(height: 30),
        // texto aguardando
        Center(child: TextoSimples(texto: 't_081'.tr, tamanho: 18)),
        //
        SizedBox(height: 25),
        //
        textoTempoAguardandoChamadoSerAceito(),
        //
        SizedBox(height: 50),
        // botão cancelar chamado
        botaoCancelarAjuda(context),
      ],
    ),
  );
  //
}


//
//
//----------------------------------------
Widget iconeAnimadoAguardando(BuildContext context) {
  return Image.asset(
    "lib/assets/gif_ampulheta_animada.gif",
    width: 80,
    height: 80,
    fit: BoxFit.contain,
  );
}




//
//
//-------------------------------------------------------
Widget textoTempoAguardandoChamadoSerAceito() {
  return Center(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextoSimples(texto: 't_082'.tr, tamanho: 14),
        SizedBox(width: 20),
        GetBuilder<ControllerChamado>(
          id: 'tempoAguardandoAtendimento',
          builder: (ctl) => TextoSimples(
            texto: '${ctl.tempoAguardandoAtendimento}',
            tamanho: 18,
            cor: Colors.green,
            bold: true,
          ),
        ),
      ],
    ),
  );
}



//
//
//---------------------------------------
Widget botaoCancelarAjuda(BuildContext context) {
  return customElevatedButton(
    funcao: () {
      Get.find<ControllerChamado>().cancelarAberturaChamado(context);
    },
    texto: 't_009'.tr,
  );
}