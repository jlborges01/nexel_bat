//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//--------------------------------------------------
Future<String> postAdicionarChamado({
  required String? codRecordDepartamentoSelecionado, //
  required String? codRecordWorkcenterSelecionado,
  required String? codRecordEquipamentoSelecionado,
  required String? codRecordMotivoSelecionado,
  required String? comentarioController,

}) async {
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordFabrica": usuario.codRecordFabrica,
      "codRecordDepartamento": codRecordDepartamentoSelecionado,
      "codRecordWorkcenter": codRecordWorkcenterSelecionado,
      "codRecordEquipamento": codRecordEquipamentoSelecionado,
      "codRecordMotivo": codRecordMotivoSelecionado,
      "desComentario": comentarioController,
      "codRecordUsuario": Globais.codRecordUserChamado,
      "codRecordGrupoSolucionador": Globais.codRecordGrupoChamado,
    };

    //
    // monta a url
    String url = '/nexel/chamado/addchamado';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;

  } catch (e) {
    print('erro getListaEstrutura: $e');
    retorno = 'erro';
  }

  return retorno;
}
