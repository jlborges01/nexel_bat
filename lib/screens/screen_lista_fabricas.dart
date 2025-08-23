//
//
//
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:nexel/comunicacao_api/api_post.dart";
import "package:nexel/main.dart";
import "package:nexel/screens/screen_home.dart";
import "package:nexel/utils/variaveis_globais.dart";
import "package:nexel/widget_comum/widget_comun.dart";

//
//
//
class ScreenListaFabricas extends StatefulWidget {
  const ScreenListaFabricas({super.key});

  @override
  State<ScreenListaFabricas> createState() => _ScreenListaFabricasState();
}

class _ScreenListaFabricasState extends State<ScreenListaFabricas> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 20.0, right: 20.0, top: 20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              children: [
                //
                Image.asset('lib/assets/logo_nexel.png', height: 80),

                //
                SizedBox(height: 20),

                //
                Center(child: TextoSimples(texto: 't_021'.tr, tamanho: 18)),

                //
                SizedBox(height: 20),

                //
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: Globais.listaFabricas.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.all(8),
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: Color.fromRGBO(
                            240,
                            240,
                            240,
                            1,
                          ), // Cor da borda
                          width: 1, // Espessura da borda
                        ),
                      ),
                      child: ListTile(
                        leading: Image.asset(
                          'lib/assets/icone-factory.png',
                          height: 40,
                        ),
                        title: Text(
                          Globais.listaFabricas[index].desFabrica.toString(),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          //]
                          fabricaSelecionada(index);
                          //
                        },
                        //
                      ),
                      //
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      //
    );
  }

  //
  //
  //
  void fabricaSelecionada(int index) async {
    try {
      // atualiza os campos referente à fabrica que foi selecionada
      usuario.codRecordFabrica = Globais.listaFabricas[index].codRecord;
      usuario.desFabrica = Globais.listaFabricas[index].desFabrica;

      //
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codFabrica": '',
        "desFabrica": usuario.desFabrica,
      };

      //
      // monta a url
      String url = '/nexel/log/fabrica';

      //
      chamarApiPost(bodySend, url, usuario.token ?? '');

      //
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => ScreenHome()),
      );
    } catch (e) {
      print('erro: [$e]');
    }
  }

  //
  //
}
