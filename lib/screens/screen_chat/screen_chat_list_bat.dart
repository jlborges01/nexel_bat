//
//
//
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:nexel/screens/screen_chat/screen_novo_chat.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:collection/collection.dart';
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
  bool gerandoLista = true;

  //
  //
  //
  @override
  void initState() {
    super.initState();

    Globais.listaMensagens.clear();

    Globais.procurarNovasMensagensLista = true;

    //_buscarMensagensUsuario();

    _monitoraNovasMensagens();
  }

  @override
  void dispose() {
    super.dispose();
    Globais.procurarNovasMensagensLista = false;
  }

  //
  //
  //
  Future<void> _monitoraNovasMensagens() async {
    //
    while (Globais.procurarNovasMensagensLista) {
      //
      try {
        //
        // ignore: use_build_context_synchronously
        String listaMensagens = await pesquisarMensagemListaChat(context);

        List<Mensagem> listaTemporaria = [];

        if (listaMensagens == 'erro' || listaMensagens == '[]') {
        } else {
          //
          //
          List<dynamic> jsonMensagens = json.decode(listaMensagens);

          for (int x = 0; x < jsonMensagens.length; x++) {
            //
            Mensagem novaMensagem = Mensagem();
            novaMensagem.codRecordChat = jsonMensagens[x]['cod_record_chat'];
            novaMensagem.indGrupo = jsonMensagens[x]['ind_grupo'];
            novaMensagem.nomeExibicao = jsonMensagens[x]['nome_exibicao'];
            novaMensagem.indTipoMensagem =
                jsonMensagens[x]['ind_tipo_mensagem'];
            novaMensagem.valMensagemTexto =
                jsonMensagens[x]['val_mensagem_texto'];
            novaMensagem.dttRecord = jsonMensagens[x]['dtt_record'];
            novaMensagem.profilePicture = base64Decode(
              jsonMensagens[x]['profile_picture'],
            );
            novaMensagem.qtdMensagensNaoLidas =
                jsonMensagens[x]['qtd_mensagens_nao_lidas'];
            //
            listaTemporaria.add(novaMensagem);

            //
          }
          int tamanhoAnterior = Globais.listaMensagens.length;
          int tamanhoNova = listaTemporaria.length;

          if (tamanhoAnterior == tamanhoNova) {
            for (int x = 0; x < listaTemporaria.length; x++) {
              final comparaMensagem = const DeepCollectionEquality().equals(
                Globais.listaMensagens[x].toJson(),
                listaTemporaria[x].toJson(),
              );

              if (!comparaMensagem) {
                setState(() {
                  Globais.listaMensagens[x] = listaTemporaria[x];
                });
              }
            }

            //
          } else {
            setState(() {
              Globais.listaMensagens = listaTemporaria;
              gerandoLista = false;
            });
          }
        }

        //
      } catch (e) {
        print('erro monitarNovasMensagens: $e');
      }
      //
      await Future.delayed(Duration(seconds: 2));
    }
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: gerandoLista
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
                        itemCount: Globais.listaMensagens.length,
                        shrinkWrap:
                            true, // ← diz para ocupar só o espaço necessário
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final chat = Globais.listaMensagens[index];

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
                                    deletarChatSelecionado(chat.codRecordChat);
                                  },
                                  btnCancelText: 't_009'.tr,
                                  btnOkText: 't_008'.tr,
                                ).show();
                              }
                            },
                            onTap: () {
                              Globais.chatSelecionadoProfile =
                                  chat.profilePicture;
                              Globais.chatSelecionadoNome = chat.nomeExibicao;
                              Globais.chatSelecionadoIndGrupo = chat.indGrupo;

                              Globais.procurarNovasMensagensLista = false;

                              Get.toNamed('/chat')?.then((_) {
                                setState(() {
                                  Globais.procurarNovasMensagensLista = true;
                                  _monitoraNovasMensagens();
                                });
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
  }

  //
  //
  //
  void deletarChatSelecionado(String codRecordChat) async {
    try {
      // vai verificar se o servidor responde
      var bodySend = {
        "device": usuario.nomeDevice,
        "ipAddress": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": codRecordChat,
      };

      // monta a url
      String url = '/nexel/usuario/deletarchat';

      String respostaServidor = await chamarApiPost(
        bodySend,
        url,
        usuario.token.toString(),
      );

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }
    } catch (e) {
      print('erro: [$e');
    }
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
          Globais.procurarNovasMensagensLista = false;
          Navigator.push(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => ScreenNovoChat()),
          ).then((_) {
            setState(() {
              Globais.procurarNovasMensagensLista = true;
            });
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
                  Globais.procurarNovasMensagensLista = false;
                  Navigator.push(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(builder: (context) => ScreenNovoChat()),
                  ).then((_) {
                    setState(() {
                      Globais.procurarNovasMensagensLista = true;
                    });
                  });
                },
                child: Text('t_059'.tr),
              ),
            ),
            PopupMenuItem(
              child: InkWell(
                onTap: () {
                  Globais.procurarNovasMensagensLista = false;
                  Navigator.push(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(builder: (context) => ScreenNovoChat()),
                  ).then((_) {
                    setState(() {
                      Globais.procurarNovasMensagensLista = true;
                    });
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
