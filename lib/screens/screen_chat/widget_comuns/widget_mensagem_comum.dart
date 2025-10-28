//
//
//
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;

//
//
//
Padding mensagemTipoTexto(String mensagem, String tipo) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: GestureDetector(
      onLongPress: () {
        Share.share(mensagem);
      },
      child: TextoSimples(
        texto: mensagem,
        tamanho: tipo == 'enviada'
            ? Globais.tamanhoFonteMensagemEnviada
            : Globais.tamanhoFonteMensagemRecebida,
        cor: tipo == 'enviada' ? Globais.corLetraMensagemEnviada : Globais.corLetraMensagemRecebida,
      ),
    ),
  );
}

//
//
//
Padding mensagemTipoChamado(String mensagem) {
  //
  var jsonChamado = json.decode(mensagem);

  var departamento = jsonChamado[0]['departamento'];
  var workcenter = jsonChamado[0]['workcenter'];
  var equipamento = jsonChamado[0]['equipamento'];
  var motivo = jsonChamado[0]['motivo'];
  var dataChamado = DateFormat(
    'dd/MM/2025 HH:mm',
  ).format(DateTime.parse(jsonChamado[0]['data_chamado']));

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: GestureDetector(
      onLongPress: () {
        Share.share(mensagem);
      },
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 80, child: TextoSimples(texto: 'departamento:', tamanho: 12)),
              TextoSimples(texto: departamento, tamanho: 14, cor: Colors.black, bold: true),
            ],
          ),
          Divider(thickness: 1),
          Row(
            children: [
              SizedBox(width: 80, child: TextoSimples(texto: 'workcenter:', tamanho: 12)),
              TextoSimples(texto: workcenter, tamanho: 14, cor: Colors.black, bold: true),
            ],
          ),
          Divider(thickness: 1),
          Row(
            children: [
              SizedBox(width: 80, child: TextoSimples(texto: 'equipamento:', tamanho: 12)),
              TextoSimples(texto: equipamento, tamanho: 14, cor: Colors.black, bold: true),
            ],
          ),
          Divider(thickness: 1),
          Row(
            children: [
              SizedBox(width: 80, child: TextoSimples(texto: 'motivo:', tamanho: 12)),
              SizedBox(
                width: 140,
                child: TextoSimples(texto: motivo, tamanho: 14, cor: Colors.black, bold: true),
              ),
            ],
          ),
          Divider(thickness: 1),
          Row(
            children: [
              SizedBox(width: 80, child: TextoSimples(texto: 'data chamado:', tamanho: 12)),
              SizedBox(
                width: 140,
                child: TextoSimples(texto: dataChamado, tamanho: 14, cor: Colors.black, bold: true),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

//
//
//
Widget mensagemTipoImagem(BuildContext context, String codRecord) {
  return SizedBox(
    width: 150,
    height: 150,
    child: GestureDetector(
      onLongPress: () async {
        final response = await http.get(
          Uri.parse(
            'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=$codRecord',
          ),
        );

        if (response.statusCode == 200) {
          final tempDir = await getTemporaryDirectory();
          final filePath = '${tempDir.path}/image_temp.png';
          final file = File(filePath);
          await file.writeAsBytes(response.bodyBytes);
          Share.shareXFiles([XFile(file.path)], text: 'Nexel');
        }
        //
      },
      onTap: () {
        String urlImagem =
            'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=$codRecord';
        mostrarImagemEmDestaque(context, urlImagem);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CachedNetworkImage(
          imageUrl:
              'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=$codRecord',
          placeholder: (context, url) => Center(
            child: SizedBox(
              height: 30,
              width: 30,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (context, url, error) => Icon(Icons.error),
          fit: BoxFit.cover,
        ),
      ),
    ),
  );
}

//
//
//
void mostrarImagemEmDestaque(BuildContext context, String urlImagem) {
  showDialog(
    context: context,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(5),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: InteractiveViewer(
          child: CachedNetworkImage(
            imageUrl: urlImagem,
            placeholder: (context, url) => Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => Icon(Icons.error, color: Colors.white),
            fit: BoxFit.contain,
          ),
        ),
      ),
    ),
  );
}

//
//
//
Widget mostrarData(String dttRecord) {
  return Center(
    child: Container(
      width: 100,
      height: 20,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        color: Color.fromRGBO(240, 240, 240, 1), // cor de fundo
        borderRadius: BorderRadius.circular(12), // borda arredondada
      ),
      child: Center(child: TextoSimples(texto: dttRecord, tamanho: 12)),
    ),
  );
}

//
//
//
Widget buildAvatarChat(String? indGrupo, Uint8List? chatSelecionadoProfile) {
  //
  if (indGrupo == '1') {
    //
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
          width: 1, // Largura da borda
        ),
      ),
      child: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.groups)),
    );
    //
  } else if (chatSelecionadoProfile!.isNotEmpty) {
    //
    return Container(
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
          width: 1, // Largura da borda
        ),
      ),
      child: CircleAvatar(backgroundImage: MemoryImage(chatSelecionadoProfile)),
    );
    //
  } else {
    //
    return const CircleAvatar(child: Icon(Icons.person));
    //
  }
}
