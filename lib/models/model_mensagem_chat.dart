//
//
//
//
class MensagemChat {
  //
  String codRecord = '';
  String codRecordFabrica = '';
  String codRecordChat = '';
  String codRecordRemetente = '';
  String valMensagemTexto = '';
  String indTipoMensagem = '';
  String valUrlArquivo = '';
  String codRecordMensagemResposta = '';
  String dttRecord = '';

  MensagemChat();

  Map<String, dynamic> toJson() {
    return {
      'cod_record': codRecord,
      'cod_record_fabrica': codRecordFabrica,
      'cod_record_chat': codRecordChat,
      'cod_record_remetente': codRecordRemetente,
      'val_mensagem_texto': valMensagemTexto,
      'ind_tipo_mensagem': indTipoMensagem,
      'val_url_arquivo': valUrlArquivo,
      'cod_record_mensagem_resposta': codRecordMensagemResposta,
      'dtt_record': dttRecord,
    };
  }

  factory MensagemChat.fromJson(Map<String, dynamic> json) {
    return MensagemChat()
      ..codRecord = json['cod_record'] ?? ''
      ..codRecordFabrica = json['cod_record_fabrica'] ?? ''
      ..codRecordChat = json['cod_record_chat'] ?? ''
      ..codRecordRemetente = json['cod_record_remetente'] ?? ''
      ..valMensagemTexto = json['val_mensagem_texto'] ?? ''
      ..indTipoMensagem = json['ind_tipo_mensagem'] ?? ''
      ..valUrlArquivo = json['val_url_arquivo'] ?? ''
      ..codRecordMensagemResposta = json['cod_record_mensagem_resposta'] ?? ''
      ..dttRecord = json['dtt_record'] ?? '';
  }
}
