//
//
//
//
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_barra_inferior_mensagem.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_enviada.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_recebida.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'widget_comuns/widget_mensagem_comum.dart';

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
class ScreenChatBat extends StatefulWidget {
  const ScreenChatBat({super.key});

  @override
  State<ScreenChatBat> createState() => _ScreenChatBatState();
}

//
//
//
//
class _ScreenChatBatState extends State<ScreenChatBat> {
  //
  //bool _emojiVisible = false;

  //
  //
  @override
  void initState() {
    super.initState();
    FlutterBackgroundService().invoke('chatAberto', {
      'codRecordChat': Globais.chatSelecionadoCodRecord,
    });
  }

  //
  //
  //
  @override
  void dispose() {
    Get.delete<ControllerChatDireto>();
    //
    FlutterBackgroundService().invoke('chatAberto', {'codRecordChat': ''});
    super.dispose();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    double maxWidthMensagem = MediaQuery.of(context).size.width < 400 ? 250 : 500;
    //
    return GetBuilder<ControllerChatDireto>(
      init: ControllerChatDireto(),
      builder: (ctl) {
        //
        return Scaffold(
          //
          backgroundColor: Globais.corBackgroundTela,
          //
          appBar: appBar(),
          //
          body: SafeArea(
            top: true,
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // area do chat
                    Expanded(
                      child: ctl.gerandoListaChatDireto
                          ? mensagemAguardeGerandoLista()
                          : ctl.erroLeitura
                          ? mensagemErroLeitura()
                          : Scrollbar(
                              controller: ctl.scrollController,
                              interactive: true,
                              thumbVisibility: true,
                              // força exibição da barra
                              trackVisibility: true,
                              // mostra o trilho se quiser
                              thickness: 6,
                              // espessura da barra
                              radius: Radius.circular(8),
                              // borda arredondada
                              child: ListView.builder(
                                itemCount: ctl.listaMensagensChat.length,
                                controller: ctl.scrollController,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  //
                                  var chat = ctl.listaMensagensChat[index];
                                  //
                                  return chat.indTipoMensagem == 'data'
                                      ? mostrarData(chat.dttRecord)
                                      : chat.codRecordRemetente != usuario.codRecord
                                      ? mensagemRecebida(context, chat, maxWidthMensagem)
                                      : mensagemEnviada(context, chat, maxWidthMensagem);
                                },
                              ),
                            ),
                    ),
                    //
                    // barra onde digita a mensagem nova
                    //barraInferiorDigitarMensagem(),
                    BarraInferiorDigitarMensagem(),
                    //
                    //
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

/*
  //
  //
  //
  Widget barraInferiorDigitarMensagem() {
    return GetBuilder<ControllerChatDireto>(
      builder: (ctl) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFF0062C3),
                  //borderRadius: BorderRadius.circular(35),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        !_emojiVisible
                            ? Icons.emoji_emotions_outlined
                            : Icons.keyboard_alt_outlined,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _emojiVisible = !_emojiVisible;
                          if (_emojiVisible) {
                            FocusScope.of(context).unfocus();
                          } else {
                            ctl.focusNode.requestFocus();
                          }
                        });
                      },
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 6.0, bottom: 6.0),
                        child: TextField(
                          controller: ctl.mensagemTextoController,
                          focusNode: ctl.focusNode,
                          maxLines: 5,
                          onTap: () {
                            setState(() {
                              _emojiVisible = false;
                            });
                          },
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 't_054'.tr,
                            contentPadding: EdgeInsets.only(left: 6.0, top: 12.0),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 30,
                      child: IconButton(
                        icon: Icon(Icons.attach_file, color: Colors.white),
                        onPressed: selecionarImagemGaleria,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.send_outlined, color: Colors.green),
                      onPressed: () =>
                          ctl.enviarMensagemTexto(ctl.mensagemTextoController.text.trim()),
                    ),
                  ],
                ),
              ),
            ),
            if (_emojiVisible)
              SizedBox(
                height: 250,
                child: EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    ctl.mensagemTextoController.text += emoji.emoji;
                    ctl.mensagemTextoController.selection = TextSelection.fromPosition(
                      TextPosition(offset: ctl.mensagemTextoController.text.length),
                    );
                  },
                  config: Config(
                    emojiViewConfig: EmojiViewConfig(emojiSizeMax: 28),
                    checkPlatformCompatibility: true,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

*/

  /*
  //
  //
  //
  Padding mensagemEnviada(MensagemChat chat, double maxWidthMensagem) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, right: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidthMensagem, minWidth: 100),
            child: Card(
              elevation: 3,
              color: Globais.corBackgroundMensagemEnviada,
              child: chat.indTipoMensagem == 'texto'
                  ? _mensagemTipoTexto(chat.valMensagemTexto, 'enviada')
                  : chat.indTipoMensagem == 'imagem'
                  ? _mensagemTipoImagem(chat.codRecord)
                  : _mensagemTipoChamado(chat.valMensagemTexto),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextoSimples(texto: chat.dttRecord, tamanho: 12, cor: Colors.black),
          ),
        ],
      ),
    );
  }

  //
  //
  //
  Padding mensagemRecebida(MensagemChat chat, double maxWidthMensagem) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidthMensagem, minWidth: 100),
            child: Card(
              elevation: 3,
              color: Globais.corBackgroundMensagemRecebida,
              child: chat.indTipoMensagem == 'texto'
                  ? _mensagemTipoTexto(chat.valMensagemTexto, 'recebida')
                  : chat.indTipoMensagem == 'imagem'
                  ? _mensagemTipoImagem(chat.codRecord)
                  : _mensagemTipoChamado(chat.valMensagemTexto),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: TextoSimples(texto: chat.dttRecord, tamanho: 12, cor: Colors.black),
          ),
        ],
      ),
    );
  }

  //
  //
  //
  Padding _mensagemTipoChamado(String mensagem) {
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
                  child: TextoSimples(
                    texto: dataChamado,
                    tamanho: 14,
                    cor: Colors.black,
                    bold: true,
                  ),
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
  Padding _mensagemTipoTexto(String mensagem, String tipo) {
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
          cor: tipo == 'enviada'
              ? Globais.corLetraMensagemEnviada
              : Globais.corLetraMensagemRecebida,
        ),
      ),
    );
  }

  //
  //
  //
  Widget _mensagemTipoImagem(String codRecord) {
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
  Future<void> selecionarImagemGaleria() async {
    final ImagePicker picker = ImagePicker();

    final XFile? imagemSelecionada = await picker.pickImage(source: ImageSource.gallery);

    if (imagemSelecionada != null) {
      File imagem = File(imagemSelecionada.path);

      // Mostra o bottom sheet de confirmação antes de enviar

      if (!mounted) return;

      bool? confirmarEnvio = await showModalBottomSheet<bool>(
        context: context, // ou use seu context, se tiver
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => BottomSheetConfirmarImagem(imagem: imagem),
      );

      // Se o usuário confirmou, envia a imagem
      if (confirmarEnvio == true) {
        Get.put(ControllerChatDireto()).enviarImagem(imagem);
      }
    }
  }

  //
  //
  //
  Widget _buildAvatarChat(String? indGrupo, Uint8List? chatSelecionadoProfile) {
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
  */
  //
  //
  //

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          buildAvatarChat(Globais.chatSelecionadoIndGrupo, Globais.chatSelecionadoProfile),
          SizedBox(width: 5),
          TextoSimples(texto: '${Globais.chatSelecionadoNome}', tamanho: 16, cor: Colors.white),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {
            Get.find<ControllerChatDireto>().procurarNovasMensagens = false;
            Get.toNamed('/configurarchatdireto')?.then((_) {
              Get.find<ControllerChatDireto>().procurarNovasMensagens = true;
              Get.find<ControllerChatDireto>().buscarNovasMensagens();
            });
          },
          icon: const Icon(Icons.settings),
          color: Colors.white,
        ),
      ],
    );
  }



}
