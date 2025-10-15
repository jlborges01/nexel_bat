//
//
//
import 'dart:ui';

import 'package:nexel/utils/variaveis_globais.dart';
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
Future<void> gravarPreferenceConfigChatDireto() async {
  //
  //
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(
    'corBackgroundTela',
    Globais.corBackgroundTela.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase(),
  );
  await prefs.setString(
    'corBackgroundMensagemEnviada',
    Globais.corBackgroundMensagemEnviada.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase(),
  );
  await prefs.setString(
    'corLetraMensagemEnviada',
    Globais.corLetraMensagemEnviada.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase(),
  );
  await prefs.setString(
    'tamanhoFonteMensagemEnviada',
    Globais.tamanhoFonteMensagemEnviada.toString(),
  );
  await prefs.setString(
    'corBackgroundMensagemRecebida',
    Globais.corBackgroundMensagemRecebida
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .toUpperCase(),
  );
  await prefs.setString(
    'corLetraMensagemRecebida',
    Globais.corLetraMensagemRecebida.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase(),
  );
  await prefs.setString(
    'tamanhoFonteMensagemRecebida',
    Globais.tamanhoFonteMensagemRecebida.toString(),
  );
  //
}

//
//
//
Future<void> buscarPreferenceConfigChatDireto() async {
  //
  //
  //
  try {
    //
    final prefs = await SharedPreferences.getInstance();

    Globais.corBackgroundTela = Color(
      int.parse(prefs.getString('corBackgroundTela') ?? 'FFF3F3F3', radix: 16),
    );
    Globais.corBackgroundMensagemEnviada = Color(
      int.parse(prefs.getString('corBackgroundMensagemEnviada') ?? 'FF36F111', radix: 16),
    );
    Globais.corLetraMensagemEnviada = Color(
      int.parse(prefs.getString('corLetraMensagemEnviada') ?? 'FF000000', radix: 16),
    );
    Globais.tamanhoFonteMensagemEnviada = 12.0;
    Globais.corBackgroundMensagemRecebida = Color(
      int.parse(prefs.getString('corBackgroundMensagemRecebida') ?? 'FFFFFFFF', radix: 16),
    );
    Globais.corLetraMensagemRecebida = Color(
      int.parse(prefs.getString('corLetraMensagemRecebida') ?? 'FF000000', radix: 16),
    );
    Globais.tamanhoFonteMensagemRecebida = 12.0;

    //
  } catch (e) {
    print('erro buscarConfiguracaoTelaPreferences(): $e');
  }
  //
  //
}
