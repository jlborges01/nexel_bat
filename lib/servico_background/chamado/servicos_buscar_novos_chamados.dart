//
//
//
// Importações
import 'dart:convert';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/comunicacao_api/get/get_busca_novos_chamados.dart';
import 'package:nexel/servico_background/chamado/servicos_callkit_incoming.dart';
import 'package:nexel/servico_background/on_start/servicos_on_start_android.dart';

//
//
//
// Importa a função que pesquisa novos chamados
Future<void> buscarNovosChamados() async {
  try {
    String novosChamados = await getBuscarNovosChamados();

    if (novosChamados != 'erro' && novosChamados != '' && novosChamados != '[]') {
      //
      List<dynamic> jsonNotificacoes = json.decode(novosChamados);
      //
      for (int x = 0; x < jsonNotificacoes.length; x++) {
        //
        Map<String, dynamic> jsonNot = jsonDecode(jsonNotificacoes[x]['des_notificacao']);

        //
        if (jsonNotificacoes[x]['tipo_notificacao'] == 'chamado') {

          codRecordChamado = jsonNotificacoes[x]['cod_record_chamado'];
          //
          //
          String localChamado =
              '${jsonNot['departamento']} / ${jsonNot['workcenter']} / '
              '${jsonNot['equipamento']}';
          //
          //
          realizarChamadaCallkit(
            inCodRecordChamado: jsonNotificacoes[x]['cod_record_notificacao'],
            inNomeRemetente: jsonNot['nomeRemetente'],
            inLocalChamado: localChamado,
          );
          //
        }
        //
        // vai confirmar notificacao
        //
        //await postAtualizarStatusChamadoBackground(
        //  inCodRecordChamado: jsonNotificacoes[x]['cod_record_notificacao'],
        //  inStatusChamado: 'received',
        //);
        //
      }
      //
    } else {
      if (novosChamados == 'autenticacao_token') {
        //print('não vai fazer nada porque a API não retornou coisa boa');
        FlutterBackgroundService().invoke('token');
      } else if (novosChamados == 'erro') {
        //print('não vai fazer nada porque a API não retornou coisa boa');
      }
    }
  } catch (e) {
    print('erro buscarNovosChamados(): $e');
  }
}
