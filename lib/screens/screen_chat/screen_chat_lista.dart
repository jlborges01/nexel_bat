//
//
//
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:nexel/screens/screen_chat/screen_chat_novo.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:get/get.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:nexel/screens/screen_chat/methods/screen_chat_methods.dart';

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
//final controller = Get.put(ControllerChat());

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
    super.dispose();
    Get.delete<ControllerChat>();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    //final controller = Get.find<ControllerChat>();
    //
    return GetBuilder<ControllerChat>(
      init: ControllerChat(),
      builder: (ctl) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: appBar(),
          body: ctl.gerandoListaChats
              ? circular()
              : ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Stack(
                    children: [
                      ListView(
                        children: [
                          SizedBox(height: 20),
                          //
                          barraPesquisa(),
                          //
                          SizedBox(height: 20),
                          //
                          ListView.builder(
                            itemCount: ctl.chatListaMensagens.length,
                            shrinkWrap:
                                true, // ← diz para ocupar só o espaço necessário
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final chat = ctl.chatListaMensagens[index];

                              var textoUltimaMensagem = '';

                              if (chat.indTipoMensagem == 'texto') {
                                textoUltimaMensagem = encrypter.decrypt(
                                  encrypt.Encrypted.fromBase64(
                                    chat.valMensagemTexto,
                                  ),
                                  iv: iv,
                                );
                              }

                              return ListTile(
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
                                      closeIcon: const Icon(
                                        Icons.close_fullscreen_outlined,
                                      ),
                                      title: '',
                                      desc: 't_058'.tr,
                                      onDismissCallback: (type) {},
                                      btnCancelOnPress: () {
                                        print('cancelar');
                                      },
                                      btnOkOnPress: () {
                                        ctl.deletarChatSelecionado(
                                          chat.codRecordChat,
                                        );
                                      },
                                      btnCancelText: 't_009'.tr,
                                      btnOkText: 't_008'.tr,
                                    ).show();
                                  }
                                },
                                onTap: () {
                                  ctl.chatSelecionadoProfile =
                                      chat.profilePicture;
                                  ctl.chatSelecionadoNome = chat.nomeExibicao;
                                  ctl.chatSelecionadoIndGrupo = chat.indGrupo;

                                  ctl.pararLeituraListaNovasMensagens();

                                  Get.toNamed('/chat')?.then((_) {
                                    ctl.monitoraListaNovasMensagens();
                                  });
                                  //
                                },
                                leading: _buildAvatar(chat),
                                title: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Row(
                                      children: [
                                        //
                                        nomeExibicao(chat.nomeExibicao),
                                        //
                                        dataUltimaMensagem(chat.dttRecord),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        //
                                        textoUltimaMensagemRecebida(
                                          chat.indTipoMensagem,
                                          textoUltimaMensagem,
                                        ),
                                        //
                                        qtdMensagensNaoLidas(
                                          chat.qtdMensagensNaoLidas,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      //
                      // icone adicionar novo chat
                      iconeAdicionarNovoChat(),
                      //
                    ],
                  ),
                ),
        );
      },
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
          Get.find<ControllerChat>().pararLeituraListaNovasMensagens();
          Navigator.push(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => ScreenNovoChat()),
          ).then((_) {
            Get.find<ControllerChat>().monitoraListaNovasMensagens();
          });
        },
        backgroundColor: Color(0xFF1E8521),
        child: Icon(Icons.add_comment, color: Colors.white),
      ),
    );
  }

  //
  //
  //
  Center circular() {
    return Center(
      child: ListView(
        children: [
          SizedBox(height: 60),
          Center(child: CircularProgressIndicator()),
          SizedBox(height: 15),
          Center(child: TextoSimples(texto: 't_053'.tr, tamanho: 16)),
        ],
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0062C3),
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
                  Get.find<ControllerChat>().pararLeituraListaNovasMensagens();
                  Navigator.push(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(builder: (context) => ScreenNovoChat()),
                  ).then((_) {
                    Get.find<ControllerChat>().monitoraListaNovasMensagens();
                  });
                },
                child: Text('t_059'.tr),
              ),
            ),
            PopupMenuItem(
              child: InkWell(
                onTap: () {
                  Get.find<ControllerChat>().pararLeituraListaNovasMensagens();
                  Navigator.push(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(builder: (context) => ScreenNovoChat()),
                  ).then((_) {
                    Get.find<ControllerChat>().monitoraListaNovasMensagens();
                  });
                },
                child: Text('t_060'.tr),
              ),
            ),
          ],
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
    return Expanded(child: TextoSimples(texto: nome, tamanho: 16, bold: true));
  }

  //
  //
  //
  Widget textoUltimaMensagemRecebida(
    String tipoMensagem,
    String textoMensagem,
  ) {
    return Expanded(
      child: Container(
        child: tipoMensagem == 'texto'
            ? TextoSimples(
                texto:
                    '${textoMensagem.length < 33 ? textoMensagem : textoMensagem.substring(0, 33)}..',
                tamanho: 12,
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
  SizedBox qtdMensagensNaoLidas(String quantidade) {
    return SizedBox(
      width: 35,
      child: Center(
        child: quantidade == '0'
            ? null
            : CircleAvatar(
                radius: 10,
                backgroundColor: Colors.green,
                child: TextoSimples(
                  texto: quantidade,
                  tamanho: 12,
                  cor: Colors.white,
                ),
              ),
      ),
    );
  }

  //
  //
  //
  SizedBox dataUltimaMensagem(String data) {
    return SizedBox(
      width: 35,
      child: Center(
        child: TextoSimples(texto: data, tamanho: 10, cor: Colors.green),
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
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.groups),
        ),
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
