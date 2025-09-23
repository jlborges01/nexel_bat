//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenNovoChat extends StatefulWidget {
  const ScreenNovoChat({super.key});

  @override
  State<ScreenNovoChat> createState() => _ScreenNovoChatState();
}

//
//
//
class _ScreenNovoChatState extends State<ScreenNovoChat> {
  //
  //
  final TextEditingController _pesquisaController = TextEditingController();
  List<Usuario> listaUsuarioCompleta = [];
  List<Usuario> listaUsuarioCompletaFiltrada = [];
  bool gerandoLista = true;

  //
  //
  //
  @override
  void initState() {
    super.initState();
    //
    buscaListaCompletaUsuarios();

    _pesquisaController.addListener(() {
      setState(() {}); // Reconstrói o widget para atualizar o suffixIcon
    });
    //
  }

  //
  //
  //
  @override
  void dispose() {
    _pesquisaController.dispose();
    super.dispose();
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
          : ListView(
              children: [
                //
                SizedBox(height: 20),
                //
                barraPesquisa(),
                //
                SizedBox(height: 10),
                //
                ListView.builder(
                  shrinkWrap: true, // ← diz para ocupar só o espaço necessário
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: listaUsuarioCompletaFiltrada.length,
                  itemBuilder: (context, index) {
                    final user = listaUsuarioCompletaFiltrada[index];
                    return Center(
                      child: ListTile(
                        onTap: () {
                          buscarCodRecordChat(
                            user.codRecord ?? '',
                            user.profile ?? '',
                            user.nomeUsuario ?? '',
                          );
                        },
                        leading: _buildAvatar(user),
                        title: TextoSimples(
                          texto: user.nomeUsuario.toString(),
                          tamanho: 16,
                          bold: true,
                          cor: user.indActive == '1'
                              ? Colors.black
                              : Colors.grey,
                        ),
                        subtitle: TextoSimples(
                          texto: user.email.toString(),
                          tamanho: 12,
                          cor: user.indActive == '1'
                              ? Colors.black
                              : Colors.grey,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }

  //
  //
  //
  void buscarCodRecordChat(
    String codRecordUser,
    String profile,
    String nomeExibicao,
  ) async {
    try {
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordUserChat": codRecordUser,
      };

      //
      // monta a url
      String url = '/nexel/usuario/codrecordchatusuario';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(
        bodySend,
        url,
        usuario.token ?? '',
      );

      if (respostaServidor == 'erro' || respostaServidor == '') {
        return;
      }

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }

      Globais.chatSelecionadoProfile = base64Decode(profile);
      Globais.chatSelecionadoNome = nomeExibicao;
      Globais.chatSelecionadoIndGrupo = '0';

      Get.toNamed('/chat');
    } catch (e) {
      print('erro: [$e]');
    }
  }

  //
  //
  //
  Widget _buildAvatar(Usuario user) {
    //
    if (user.profile.toString().isNotEmpty) {
      Uint8List profilePicture = base64Decode(user.profile.toString());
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
        child: CircleAvatar(backgroundImage: MemoryImage(profilePicture)),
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
  Center circular() {
    return Center(
      child: ListView(
        children: [
          SizedBox(height: 60),
          Center(child: CircularProgressIndicator()),
          SizedBox(height: 15),
          Center(child: TextoSimples(texto: 't_045'.tr, tamanho: 16)),
        ],
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_056'.tr, tamanho: 18, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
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
          controller: _pesquisaController,
          decoration: InputDecoration(
            hintText: 't_057'.tr,
            fillColor: const Color.fromRGBO(245, 245, 245, 1),
            filled: true,
            prefixIcon: IconButton(
              onPressed: () {
                //
                if (_pesquisaController.text.isEmpty) {
                  //
                  setState(() {
                    listaUsuarioCompletaFiltrada = List.from(
                      listaUsuarioCompleta,
                    );
                  });
                  //
                } else {
                  //
                  List<Usuario> listaUsuarioCompletaFiltradaTemp = [];

                  for (int x = 0; x < listaUsuarioCompleta.length; x++) {
                    if (listaUsuarioCompleta[x].nomeUsuario.toString().contains(
                      _pesquisaController.text,
                    )) {
                      print(
                        'usuario selecionado [${listaUsuarioCompleta[x].nomeUsuario}]',
                      );
                      listaUsuarioCompletaFiltradaTemp.add(
                        listaUsuarioCompleta[x],
                      );
                    }
                  }

                  print('tamanho filtrado [${listaUsuarioCompleta.length}]');

                  listaUsuarioCompletaFiltrada.clear();

                  setState(() {
                    listaUsuarioCompletaFiltrada = List.from(
                      listaUsuarioCompletaFiltradaTemp,
                    );
                  });
                  //
                }
              },
              icon: Icon(Icons.search),
            ),
            suffixIcon: _pesquisaController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      //
                      _pesquisaController.text = '';

                      print(
                        'tamanho completa [${listaUsuarioCompleta.length}]',
                      );

                      setState(() {
                        listaUsuarioCompletaFiltrada = List.from(
                          listaUsuarioCompleta,
                        );
                      });
                    },
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
          ),
          //onChanged: (value){}//_filtrarChats,
        ),
      ),
    );
  }

  //
  //
  //
  Future<void> buscaListaCompletaUsuarios() async {
    //
    try {
      //
      setState(() {
        gerandoLista = true;
      });

      //
      listaUsuarioCompleta.clear();
      listaUsuarioCompletaFiltrada.clear();

      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
      };

      //
      // monta a url
      String url = '/nexel/usuario/listacompleta';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(
        bodySend,
        url,
        usuario.token ?? '',
      );

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }

      //
      List<dynamic> jsonUsuarios = json.decode(respostaServidor);

      for (int x = 0; x < jsonUsuarios.length; x++) {
        Usuario user = Usuario();
        user.codRecord = jsonUsuarios[x]['cod_record'];
        user.nomeUsuario = jsonUsuarios[x]['nome_usuario'];
        user.email = jsonUsuarios[x]['email'];
        user.indActive = jsonUsuarios[x]['ind_active'];
        user.profile = jsonUsuarios[x]['profile'];

        if (user.codRecord != usuario.codRecord) {
          listaUsuarioCompleta.add(user);
        }
      }

      setState(() {
        listaUsuarioCompletaFiltrada = List.from(listaUsuarioCompleta);
        gerandoLista = false;
      });
      //
    } catch (e) {
      print('erro ao buscarListaCompletaUsuarios: $e');
    }
  }

  //
  //
  //
}
