//
//
//
//
// ignore_for_file: deprecated_member_use

import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
import 'package:nexel/screens/screen_chat/methods/screen_chat_methods.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

final controller = Get.put(ControllerChat());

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
  //
  bool procurarNovasMensagens = true;
  bool flagRolarAteFinal = false;
  TextEditingController mensagemTextoController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String ultimoCodRecordMensagemUsuario = '';
  bool _emojiVisible = false;
  final FocusNode _focusNode = FocusNode();
  String dataAnterior = '';

  //
  //
  @override
  void initState() {
    super.initState();
    buscarMensagensChatPrimeiraVez();
    //buscarNovasMensagens();
  }

  //
  //
  //
  @override
  void dispose() {
    procurarNovasMensagens = false; // ra de escutar para evitar memory leak
    super.dispose();
  }

  //
  //
  Future<void> buscarNovasMensagens() async {
    //
    while (procurarNovasMensagens) {
      //
      try {
        await pesquisarMensagemNovas();

        if (flagRolarAteFinal) {
          _rolarParaFinal();
          flagRolarAteFinal = false;
        }
      } catch (e) {
        print('erro buscarNovasMensagens: $e');
      }
      //
      await Future.delayed(Duration(seconds: 1));
    }
    //
  }

  //
  //
  //
  Future<void> pesquisarMensagemNovas() async {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": Globais.chatSelecionadoCodRecord,
      "codRecordMensagem": ultimoCodRecordMensagemUsuario,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listamensagenschatusuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
    );

    if (respostaServidor == 'erro') return;

    List<dynamic> jsonMensagens = json.decode(respostaServidor);

    if (jsonMensagens.isNotEmpty) {
      //
      for (int x = 0; x < jsonMensagens.length; x++) {
        //
        MensagemChat msg = MensagemChat();
        msg.codRecord = jsonMensagens[x]['cod_record'];
        msg.codRecordChat = jsonMensagens[x]['cod_record_chat'];
        msg.indTipoMensagem = jsonMensagens[x]['ind_tipo_mensagem'];
        msg.valMensagemTexto = jsonMensagens[x]['val_mensagem_texto'];
        if (msg.indTipoMensagem == 'texto') {
          msg.valMensagemTexto = encrypter.decrypt(
            encrypt.Encrypted.fromBase64(
              jsonMensagens[x]['val_mensagem_texto'],
            ),
            iv: iv,
          );
        }

        msg.dttRecord = DateFormat(
          'HH:mm',
        ).format(DateTime.parse(jsonMensagens[x]['dtt_record']));
        msg.codRecordRemetente = jsonMensagens[x]['cod_record_remetente'];

        setState(() {
          Globais.listaMensagensChat.add(msg);
        });

        ultimoCodRecordMensagemUsuario = jsonMensagens[x]['cod_record'];
      }
      //
    }
  }

  //
  //
  void buscarMensagensChatPrimeiraVez() async {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": Globais.chatSelecionadoCodRecord,
      "codRecordMensagem": '',
    };

    ultimoCodRecordMensagemUsuario = '';

    //
    Globais.listaMensagensChat.clear();

    //
    // monta a url
    String url = '/nexel/usuario/listamensagenschatusuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
    );

    if (respostaServidor == 'erro') return;

    List<dynamic> jsonMensagens = json.decode(respostaServidor);

    if (jsonMensagens.isNotEmpty) {
      //

      for (int x = 0; x < jsonMensagens.length; x++) {
        //
        MensagemChat msg = MensagemChat();
        msg.codRecord = jsonMensagens[x]['cod_record'];
        msg.codRecordChat = jsonMensagens[x]['cod_record_chat'];
        msg.indTipoMensagem = jsonMensagens[x]['ind_tipo_mensagem'];
        msg.valMensagemTexto = jsonMensagens[x]['val_mensagem_texto'];
        if (msg.indTipoMensagem == 'texto') {
          msg.valMensagemTexto = encrypter.decrypt(
            encrypt.Encrypted.fromBase64(
              jsonMensagens[x]['val_mensagem_texto'],
            ),
            iv: iv,
          );
        }

        String dataAtual = DateFormat(
          'dd/MM/yyyy',
        ).format(DateTime.parse(jsonMensagens[x]['dtt_record']));

        msg.dttRecord = DateFormat(
          'HH:mm',
        ).format(DateTime.parse(jsonMensagens[x]['dtt_record']));
        msg.codRecordRemetente = jsonMensagens[x]['cod_record_remetente'];

        if (dataAnterior != dataAtual) {
          MensagemChat msgData = MensagemChat();
          msgData.indTipoMensagem = 'data';
          msgData.dttRecord = dataAtual;
          dataAnterior = dataAtual;
          Globais.listaMensagensChat.add(msgData);
        }

        Globais.listaMensagensChat.add(msg);

        ultimoCodRecordMensagemUsuario = jsonMensagens[x]['cod_record'];
      }

      //
    }

    setState(() {
      Globais.listaMensagensChat;
      _rolarParaFinal();
    });

    buscarNovasMensagens();
    //
  }

  //
  //
  //
  void _rolarParaFinal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      }
    });
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    double maxWidthMensagem = MediaQuery.of(context).size.width < 400
        ? 250
        : 500;
    //
    return Scaffold(
      //
      backgroundColor: Colors.white,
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
                  child: Scrollbar(
                    controller: _scrollController,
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
                      itemCount: Globais.listaMensagensChat.length,
                      controller: _scrollController,
                      itemBuilder: (context, index) {
                        return Globais
                                    .listaMensagensChat[index]
                                    .indTipoMensagem ==
                                'data'
                            ? mostrarData(index)
                            : Globais
                                      .listaMensagensChat[index]
                                      .codRecordRemetente !=
                                  usuario.codRecord
                            ? mensagemRecebida(index, maxWidthMensagem)
                            : mensagemEnviada(index, maxWidthMensagem);
                      },
                    ),
                  ),
                ),
                //
                // barra onde digita a mensagem nova
                barraInferiorDigitarMensagem(),
                //
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget mostrarData(int index) {
    return Center(
      child: Container(
        width: 100,
        height: 20,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 1),
          color: Color.fromRGBO(240, 240, 240, 1), // cor de fundo
          borderRadius: BorderRadius.circular(12), // borda arredondada
        ),
        child: Center(
          child: TextoSimples(
            texto: Globais.listaMensagensChat[index].dttRecord,
            tamanho: 12,
          ),
        ),
      ),
    );
  }

  //
  //
  //
  Widget barraInferiorDigitarMensagem() {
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
                        _focusNode.requestFocus();
                      }
                    });
                  },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: TextField(
                      controller: mensagemTextoController,
                      focusNode: _focusNode,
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
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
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
                  onPressed: enviarMensagemTexto,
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
                mensagemTextoController.text += emoji.emoji;
                mensagemTextoController.selection = TextSelection.fromPosition(
                  TextPosition(offset: mensagemTextoController.text.length),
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
  }

  //
  //
  //
  Padding mensagemEnviada(int index, double maxWidthMensagem) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, right: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidthMensagem,
              minWidth: 100,
            ),
            child: Card(
              elevation: 3,
              color:
                  Globais.listaMensagensChat[index].indTipoMensagem == 'chamado'
                  ? Color.fromRGBO(255, 255, 0, 1)
                  : Color.fromRGBO(57, 213, 61, 1),
              child:
                  Globais.listaMensagensChat[index].indTipoMensagem == 'texto'
                  ? _mensagemTipoTexto(index)
                  : Globais.listaMensagensChat[index].indTipoMensagem ==
                        'imagem'
                  ? _mensagemTipoImagem(index)
                  : _mensagemTipoChamado(index),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextoSimples(
              texto: Globais.listaMensagensChat[index].dttRecord,
              tamanho: 12,
              cor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  //
  //
  //
  Padding mensagemRecebida(int index, double maxWidthMensagem) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidthMensagem,
              minWidth: 100,
            ),
            child: Card(
              elevation: 3,
              color:
                  Globais.listaMensagensChat[index].indTipoMensagem == 'chamado'
                  ? Color.fromRGBO(255, 255, 0, 1)
                  : Color.fromRGBO(240, 240, 240, 1),
              child:
                  Globais.listaMensagensChat[index].indTipoMensagem == 'texto'
                  ? _mensagemTipoTexto(index)
                  : Globais.listaMensagensChat[index].indTipoMensagem ==
                        'imagem'
                  ? _mensagemTipoImagem(index)
                  : _mensagemTipoChamado(index),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: TextoSimples(
              texto: Globais.listaMensagensChat[index].dttRecord,
              tamanho: 12,
              cor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  //
  //
  //
  Padding _mensagemTipoChamado(int index) {
    var jsonChamado = json.decode(
      Globais.listaMensagensChat[index].valMensagemTexto,
    );

    //var codRecordChamado = jsonChamado[0]['id'];
    var departamento = jsonChamado[0]['departamento'];
    var workcenter = jsonChamado[0]['workcenter'];
    var equipamento = jsonChamado[0]['equipamento'];
    var motivo = jsonChamado[0]['motivo'];
    //var comentario = jsonChamado[0]['comentario'];
    //var status = jsonChamado[0]['status'];
    //var ocorrencia = jsonChamado[0]['ocorrencia'];
    //var solucao = jsonChamado[0]['solucao'];
    var dataChamado = DateFormat(
      'dd/MM/2025 HH:mm',
    ).format(DateTime.parse(jsonChamado[0]['data_chamado']));
    //var duracao = jsonChamado[0]['duracao'];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onLongPress: () {
          Share.share(Globais.listaMensagensChat[index].valMensagemTexto);
        },
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: 80,
                  child: TextoSimples(texto: 'departamento:', tamanho: 12),
                ),
                TextoSimples(
                  texto: departamento,
                  tamanho: 14,
                  cor: Colors.black,
                  bold: true,
                ),
              ],
            ),
            Divider(thickness: 1),
            Row(
              children: [
                SizedBox(
                  width: 80,
                  child: TextoSimples(texto: 'workcenter:', tamanho: 12),
                ),
                TextoSimples(
                  texto: workcenter,
                  tamanho: 14,
                  cor: Colors.black,
                  bold: true,
                ),
              ],
            ),
            Divider(thickness: 1),
            Row(
              children: [
                SizedBox(
                  width: 80,
                  child: TextoSimples(texto: 'equipamento:', tamanho: 12),
                ),
                TextoSimples(
                  texto: equipamento,
                  tamanho: 14,
                  cor: Colors.black,
                  bold: true,
                ),
              ],
            ),
            Divider(thickness: 1),
            Row(
              children: [
                SizedBox(
                  width: 80,
                  child: TextoSimples(texto: 'motivo:', tamanho: 12),
                ),
                SizedBox(
                  width: 140,
                  child: TextoSimples(
                    texto: motivo,
                    tamanho: 14,
                    cor: Colors.black,
                    bold: true,
                  ),
                ),
              ],
            ),
            Divider(thickness: 1),
            Row(
              children: [
                SizedBox(
                  width: 80,
                  child: TextoSimples(texto: 'data chamado:', tamanho: 12),
                ),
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
  Padding _mensagemTipoTexto(int index) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onLongPress: () {
          Share.share(Globais.listaMensagensChat[index].valMensagemTexto);
        },
        child: TextoSimples(
          texto: Globais.listaMensagensChat[index].valMensagemTexto,
          tamanho: 14,
          cor: Colors.black,
        ),
      ),
    );
  }

  //
  //
  //
  SizedBox _mensagemTipoImagem(int index) {
    return SizedBox(
      width: 150,
      height: 150,
      child: GestureDetector(
        onLongPress: () async {
          final response = await http.get(
            Uri.parse(
              'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=${Globais.listaMensagensChat[index].codRecord}',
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
              'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=${Globais.listaMensagensChat[index].codRecord}';
          mostrarImagemEmDestaque(context, urlImagem);
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl:
                'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=${Globais.listaMensagensChat[index].codRecord}',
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
              placeholder: (context, url) =>
                  Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) =>
                  Icon(Icons.error, color: Colors.white),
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

    final XFile? imagemSelecionada = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (imagemSelecionada != null) {
      File imagem = File(imagemSelecionada.path);

      // Mostra o bottom sheet de confirmação antes de enviar

      if (!mounted) return;

      bool? confirmarEnvio = await showModalBottomSheet<bool>(
        context: context, // ou use seu context, se tiver
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => _BottomSheetConfirmarImagem(imagem: imagem),
      );

      // Se o usuário confirmou, envia a imagem
      if (confirmarEnvio == true) {
        enviarImagem(imagem);
      }
    }
  }

  //
  //
  //
  void enviarImagem(File imagem) async {
    try {
      final bytes = await imagem.readAsBytes();
      final imagemBase64 = base64Encode(bytes);

      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": Globais.chatSelecionadoCodRecord,
        "imagemBase64": imagemBase64,
        "tipo": "arquivo", // controle no back-end
      };

      String url = '/nexel/usuario/addmensagemimagem';

      await chamarApiPost(bodySend, url, usuario.token ?? '');

      flagRolarAteFinal = true;
    } catch (e) {
      print('Erro ao enviar imagem: $e');
    }
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0062C3),
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          _buildAvatarChat(),
          SizedBox(width: 5),
          TextoSimples(
            texto: controller.chatSelecionadoNome,
            tamanho: 16,
            cor: Colors.white,
          ),
        ],
      ),
    );
  }

  //
  //
  //
  Widget _buildAvatarChat() {
    //
    if (controller.chatSelecionadoIndGrupo == '1') {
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
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.groups),
        ),
      );
      //
    } else if (controller.chatSelecionadoProfile.isNotEmpty) {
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
        child: CircleAvatar(
          backgroundImage: MemoryImage(controller.chatSelecionadoProfile),
        ),
      );
      //
    } else {
      //
      return const CircleAvatar(child: Icon(Icons.person));
      //
    }
  }

  //
  //
  //
  void enviarMensagemTexto() async {
    try {
      //
      // criptografar mensagem
      final textoMensagemCriptografado = encrypter.encrypt(
        mensagemTextoController.text,
        iv: iv,
      );
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": Globais.chatSelecionadoCodRecord,
        "textoMensagem": textoMensagemCriptografado.base64.toString(),
      };

      //
      // monta a url
      String url = '/nexel/usuario/addmensagemtexto';

      //
      // aguarda a resposta da API
      await chamarApiPost(bodySend, url, usuario.token ?? '');

      print('envivou mensagem de texto');

      // limpa campo de mensagem
      mensagemTextoController.text = '';

      flagRolarAteFinal = true;
    } catch (e) {
      print('erro enviar mensagem: $e');
    }
  }

  //
  //
  //
}

class _BottomSheetConfirmarImagem extends StatelessWidget {
  final File imagem;

  const _BottomSheetConfirmarImagem({required this.imagem});

  @override
  Widget build(BuildContext context) {
    //
    return Center(
      child: AnimatedPadding(
        duration: Duration(milliseconds: 250),
        padding:
            MediaQuery.of(context).viewInsets +
            EdgeInsets.only(left: 12, right: 12),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //
              // Header com nome do chat
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
                child: Row(
                  children: [
                    Icon(Icons.image, color: Colors.blueGrey),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        't_055'.tr,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(height: 0),
              SizedBox(height: 12),
              //
              // Imagem com borda
              Container(
                decoration: BoxDecoration(color: Colors.grey),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: InteractiveViewer(
                    panEnabled: true,
                    // permite arrastar
                    scaleEnabled: true,
                    // permite zoom
                    minScale: 1.0,
                    maxScale: 4.0,
                    child: Image.file(imagem, height: 200, fit: BoxFit.contain),
                  ),
                ),
              ),
              SizedBox(height: 16),
              //
              // Botões
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).pop(false),
                        icon: Icon(Icons.close, color: Colors.red),
                        label: Text(
                          't_009'.tr,
                          style: TextStyle(color: Colors.red),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pop(true),
                        icon: Icon(Icons.send_rounded),
                        label: Text('t_008'.tr),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[600],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
