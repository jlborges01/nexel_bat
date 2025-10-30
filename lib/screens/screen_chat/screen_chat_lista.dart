//
//
//
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_barra_inferior_mensagem.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_enviada.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_recebida.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:get/get.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:nexel/screens/screen_chat/controller/controller_chat_lista.dart';
import 'widget_comuns/widget_mensagem_comum.dart';

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

var larguraTela = 0.0;
var alturaTela = 0.0;

//
//
//
class ScreenListChat extends StatefulWidget {
  const ScreenListChat({super.key});

  @override
  State<ScreenListChat> createState() => _ChatListScreenStateBAT();
}

//
//
//
class _ChatListScreenStateBAT extends State<ScreenListChat> {
  //
  //
  //
  //final bool _carregando = true;
  final TextEditingController _searchController = TextEditingController();

  //
  //
  //
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    //Get.delete<ControllerChat>();
    super.dispose();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    //final controller = Get.find<ControllerChat>();
    //
    larguraTela = MediaQuery.of(context).size.width;
    alturaTela = MediaQuery.of(context).size.height;

    print('Largura tela: $larguraTela  Altura tela: $alturaTela');

    //
    return GetBuilder<ControllerChat>(
      init: ControllerChat(),
      builder: (ctl) => Scaffold(
        backgroundColor: Colors.white,
        appBar: appBar(),
        body: ctl.gerandoListaChats.value
            ? mensagemAguardeGerandoLista()
            : ctl.erroLeitura.value
            ? mensagemErroLeitura()
            : larguraTela <= 880
            ? ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Stack(
                  children: [
                    ListView(
                      children: [
                        //
                        //barraPesquisa(),
                        //
                        SizedBox(height: 20),
                        //
                        listaChat(),
                        //
                      ],
                    ),
                    //
                    // icone adicionar novo chat
                    iconeAdicionarNovoChat(),
                    //
                  ],
                ),
              )
            : listaChatMensagemLateral(),
      ),
    );
  }

  //
  //
  //
  //
  Widget listaChatMensagemLateral() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // lista de chats
        Stack(
          children: [
            Container(
              color: Colors.white,
              height: double.infinity,
              width: 400,
              child: Padding(
                  padding: EdgeInsets.only(top: 15.0),
                  child: listaChat(), //
                ), //
            ),
            iconeAdicionarNovoChat(),
          ],
        ),
        // separacao
        Container(color: Colors.grey, width: 5),
        // area chat direto
        Expanded(child: chatDireto()),
      ],
    );
  }

  //
  //
  //
  Widget chatDireto() {
    double maxWidthMensagem = MediaQuery.of(context).size.width < 400 ? 250 : 500;

    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //
        cabecalhoChatDireto(),
        //
        Divider(height: 1, color: Colors.grey),
        //
        GetBuilder(
          init: ControllerChatDireto(),
          builder: (ControllerChatDireto ctl) => Expanded(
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
        ),
        //
        Globais.chatSelecionadoCodRecord != ''
            ? BarraInferiorDigitarMensagem()
            : Container(color: Colors.transparent),

        //
        Container(height: 50, color: const Color.fromARGB(255, 227, 226, 226)),
        //
      ],
    );
  }

  //
  //
  //
  //
  Widget cabecalhoChatDireto() {
    return Container(
      width: double.infinity,
      height: 60,
      color: const Color.fromARGB(255, 227, 226, 226),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          buildAvatarChat(Globais.chatSelecionadoIndGrupo, Globais.chatSelecionadoProfile),
          SizedBox(width: 5),
          TextoSimples(texto: '${Globais.chatSelecionadoNome}', tamanho: 16, cor: Colors.black),
        ],
      ), //
    );
  }

  //
  //
  //
  Widget listaChat() {
    //
    return GetBuilder(
      builder: (ControllerChat ctl) => ListView.builder(
        itemCount: ctl.chatListaMensagens.length,
        shrinkWrap: true, // ← diz para ocupar só o espaço necessário
        //physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final chat = ctl.chatListaMensagens[index];
          var selecionado = ctl.indiceSelecionado == index;

          if (larguraTela < 880) {
            selecionado = false;
          }

          var textoUltimaMensagem = '';

          if (chat.indTipoMensagem == 'texto') {
            textoUltimaMensagem = encrypter.decrypt(
              encrypt.Encrypted.fromBase64(chat.valMensagemTexto),
              iv: iv,
            );
          }

          return Padding(
            padding: EdgeInsets.only(left: 8.0, right: 8.0, top: 4.0, bottom: 4.0),
            child: Container(
              decoration: BoxDecoration(
                color: selecionado
                    ? const Color.fromARGB(255, 204, 203, 203) //
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10), // bordas arredondadas
              ),
              child: ListTile(
                onLongPress: () {
                  if (chat.indGrupo == '1') {
                    print('VAI ABRIR O GRUPO PARA EDICAO');
                    //_abrirEdicaoGrupo(chat);
                  }

                  if (chat.indGrupo == '0') {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.question,
                      width: 500,
                      headerAnimationLoop: false,
                      animType: AnimType.rightSlide,
                      showCloseIcon: true,
                      closeIcon: const Icon(Icons.close_fullscreen_outlined),
                      title: '',
                      desc: 't_058'.tr,
                      onDismissCallback: (type) {},
                      btnCancelOnPress: () {
                        print('cancelar');
                      },
                      btnOkOnPress: () {
                        ctl.deletarChatSelecionado(chat.codRecordChat);
                      },
                      btnCancelText: 't_009'.tr,
                      btnOkText: 't_008'.tr,
                    ).show();
                  }
                },
                onTap: () {
                  //
                  if (larguraTela >= 880) {
                    ctl.indiceSelecionado = index;
                    ctl.update();
                  }

                  ctl.chatSelecionadoProfile.value = chat.profilePicture;
                  ctl.chatSelecionadoNome.value = chat.nomeExibicao;
                  ctl.chatSelecionadoIndGrupo.value = chat.indGrupo;

                  Globais.chatSelecionadoCodRecord = chat.codRecordChat;
                  Globais.chatSelecionadoNome = chat.nomeExibicao;
                  Globais.chatSelecionadoIndGrupo = chat.indGrupo;
                  Globais.chatSelecionadoProfile = chat.profilePicture;
                  //
                  if (larguraTela <= 880) {
                    //
                    ctl.pararLeituraListaNovasMensagens();

                    //
                    //
                    Get.toNamed('/chat')?.then((valor) {
                      ctl.reiniciarLeituraListaNovasMensagens();
                    });
                  }
                  //
                  //
                },
                leading: _buildAvatar(chat),
                title: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      children: [
                        //
                        nomeExibicao(
                          chat.nomeExibicao //
                        ),
                        //
                        dataUltimaMensagem(chat.dttRecord),
                      ],
                    ),
                    Row(
                      children: [
                        //
                        textoUltimaMensagemRecebida(
                          chat.indTipoMensagem,
                          textoUltimaMensagem
                        ),
                        //
                        qtdMensagensNaoLidas(
                          chat.qtdMensagensNaoLidas //
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  //
  //
  //
  Widget iconeAdicionarNovoChat() {
    return Positioned(
      bottom: 70,
      right: 20,
      child: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/addchat');
        },
        backgroundColor: Color(0xFF1E8521),
        child: Icon(Icons.add_comment, color: Colors.white),
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 't_025'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        PopupMenuButton<String>(
          icon: const Icon(Icons.add),
          onSelected: (value) {
            if (value == 'nova_conversa') {
              //iniciarNovaConversa();
            } else if (value == 'criar_grupo') {
              //criarGrupo();
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              child: InkWell(
                onTap: () {
                  Get.toNamed('/addchat');
                },
                child: Text('t_059'.tr),
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () {
            configurarTamanhoFonteChat(context);
          },
          icon: const Icon(Icons.settings),
          color: Colors.white,
        ),
      ],
    );
  }

  
  //
  //
  //
  Padding barraPesquisa() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 't_032'.tr,
            fillColor: const Color.fromRGBO(245, 245, 245, 1),
            filled: true,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      //_filtrarChats('');
                    },
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
          ),
          //onChanged: (){}//_filtrarChats,
        ),
      ),
    );
  }

  //
  //
  //
  Expanded nomeExibicao(String nome) {
    return Expanded(
      child: TextoSimples(
        texto: nome,
        tamanho: Globais.tamanhoFonteChat,
        bold: true, //
      ),
    );
  }

  //
  //
  //
  Widget textoUltimaMensagemRecebida(
    String tipoMensagem,
    String textoMensagem
  ) {
    return Expanded(
      child: Container(
        child: tipoMensagem == 'texto'
            ? TextoSimples(
                texto:
                    '${textoMensagem.length < 33 ? textoMensagem : textoMensagem.substring(0, 33)}..',
                tamanho: (Globais.tamanhoFonteChat - 4),
              )
            : tipoMensagem == 'imagem'
            ? Text('\uD83D\uDCF7')
            : Text(''),
      ),
    );
  }

  //
  //
  //
  Widget qtdMensagensNaoLidas(String quantidade) {
    return Center(
      child: quantidade == '0'
          ? null
          : CircleAvatar(
              radius: 10,
              backgroundColor: Colors.green,
              child: TextoSimples(
                texto: quantidade,
                tamanho: (Globais.tamanhoFonteChat - 4),
                cor: Colors.white, //
              ),
            ),
    );
  }

  //
  //
  //
  Widget dataUltimaMensagem(String data) {
    return Center(
      child: TextoSimples(
        texto: data,
        tamanho: (Globais.tamanhoFonteChat - 5),
        cor: Colors.green, //
      ),
    );
  }

  //
  //
  //
  Widget _buildAvatar(Mensagem chat) {
    //
    if (chat.indGrupo == '1') {
      //
      return Container(
        width: 40,
        height: 40,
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
    } else if (chat.profilePicture.isNotEmpty) {
      //
      return Container(
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
            width: 1, // Largura da borda
          ),
        ),
        child: CircleAvatar(backgroundImage: MemoryImage(chat.profilePicture)),
      );
      //
    } else {
      //
      return const CircleAvatar(child: Icon(Icons.person));
      //
    }
  }
}
