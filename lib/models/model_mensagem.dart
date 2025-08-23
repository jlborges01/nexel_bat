//
//
//
//
import 'dart:convert';
import 'dart:typed_data';

//
//
//
//
class Mensagem {
  String codRecordChat = '';
  String desChat = '';
  String indGrupo = '';
  String nomeExibicao = '';
  String codUsuarioExibicao = '';
  String codRecordRemetente = '';
  String valMensagemTexto = '';
  String indTipoMensagem = '';
  String valUrlArquivo = '';
  String dttRecord = '';
  String codRecordMensagemResposta = '';
  String codRecordChatMensagemStatus = '';
  String statusSeUsuarioJaLeu = '';
  String qtdMensagensNaoLidas = '';
  Uint8List profilePicture = Uint8List(0);

  Mensagem();

  Map<String, dynamic> toJson() {
    return {
      'codRecordChat': codRecordChat,
      'desChat': desChat,
      'indGrupo': indGrupo,
      'nomeExibicao': nomeExibicao,
      'codUsuarioExibicao': codUsuarioExibicao,
      'cod_record_remetente': codRecordRemetente,
      'val_mensagem_texto': valMensagemTexto,
      'indTipo_mensagem': indTipoMensagem,
      'valUrlArquivo': valUrlArquivo,
      'dttRecord': dttRecord,
      'codRecordMensagemResposta': codRecordMensagemResposta,
      'codRecordChatMensagemStatus': codRecordChatMensagemStatus,
      'statusSeUsuarioJaLeu': statusSeUsuarioJaLeu,
      'qtdMensagensNaoLidas': qtdMensagensNaoLidas,
      'profilePicture': base64Encode(profilePicture),
    };
  }

  factory Mensagem.fromJson(Map<String, dynamic> json) {
    return Mensagem()
      ..codRecordChat = json['codRecordChat'] ?? ''
      ..desChat = json['desChat'] ?? ''
      ..indGrupo = json['indGrupo'] ?? ''
      ..nomeExibicao = json['nomeExibicao'] ?? ''
      ..codUsuarioExibicao = json['codUsuarioExibicao'] ?? ''
      ..codRecordRemetente = json['cod_record_remetente'] ?? ''
      ..valMensagemTexto = json['val_mensagem_texto'] ?? ''
      ..indTipoMensagem = json['indTipo_mensagem'] ?? ''
      ..valUrlArquivo = json['valUrlArquivo'] ?? ''
      ..dttRecord = json['dttRecord'] ?? ''
      ..codRecordMensagemResposta = json['codRecordMensagemResposta'] ?? ''
      ..codRecordChatMensagemStatus = json['codRecordChatMensagemStatus'] ?? ''
      ..statusSeUsuarioJaLeu = json['statusSeUsuarioJaLeu'] ?? ''
      ..qtdMensagensNaoLidas = json['qtdMensagensNaoLidas'] ?? ''
      ..profilePicture = base64Decode(json['profilePicture'] ?? '');
  }
}
