class ChatMessage {
  int? id;
  final int remetenteId;
  final String remetenteNome;
  final String texto;
  final String tipo;
  final DateTime dataEnvio;
  final String? arquivoUrl;
  late bool enviado;
  late bool lido;
  final int? respostaId;
  String? respostaTexto;
  String? respostaTipo;
  List<Reacao> reacoes;

  ChatMessage({
    this.id,
    required this.remetenteId,
    required this.remetenteNome,
    required this.texto,
    required this.tipo,
    required this.dataEnvio,
    this.arquivoUrl,
    this.enviado = true,
    this.lido = false,
    this.respostaId,
    this.respostaTexto,
    this.respostaTipo,
    this.reacoes = const [],
  });

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    final dynamic rawRespostaId = map['resposta_id'];

    return ChatMessage(
      id: map['id'],
      remetenteId: map['remetente_id'],
      remetenteNome: map['remetente_nome'] ?? '',
      texto: map['mensagem_texto'] ?? '',
      tipo: map['tipo'] ?? 'texto',
      dataEnvio: DateTime.parse(map['data_envio']),
      arquivoUrl: map['arquivo_url'],
      enviado: map['enviado'] ?? true,
      lido: map['lido'] ?? false,
      respostaId: (rawRespostaId is List && rawRespostaId.isNotEmpty)
          ? rawRespostaId.first
          : (rawRespostaId is int ? rawRespostaId : null),
      respostaTexto: map['resposta_texto']?.toString(),
      respostaTipo: map['resposta_tipo']?.toString(),
      reacoes: map['reacoes'] != null
          ? List<Reacao>.from(map['reacoes'].map((r) => Reacao.fromMap(r)))
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'remetente_id': remetenteId,
      'remetente_nome': remetenteNome,
      'mensagem_texto': texto,
      'tipo': tipo,
      'data_envio': dataEnvio.toIso8601String(),
      'arquivo_url': arquivoUrl,
      'enviado': enviado,
      'lido': lido,
      'resposta_id': respostaId,
      'resposta_texto': respostaTexto,
      'resposta_tipo': respostaTipo,
      'reacoes': reacoes.map((r) => r.toMap()).toList(),
    };
  }
}

class ChatPreview {
  final int id;
  final String nome;
  final bool isGroup;
  late String? fotoUrl;
  final int? idUserFoto;

  ChatPreview({
    required this.id,
    required this.nome,
    required this.isGroup,
    this.fotoUrl,
    required this.idUserFoto,
  });

  factory ChatPreview.fromMap(Map<String, dynamic> map) {
    return ChatPreview(
      id: map['id'],
      nome: map['nome_exibicao'] ?? '',
      isGroup: map['is_group'] ?? false,
      fotoUrl: map['foto_url'],
      idUserFoto: map['usuario_exibicao_id'],
    );
  }
}

class Reacao {
  final int userId;
  final String emoji;

  Reacao({required this.userId, required this.emoji});

  factory Reacao.fromMap(Map<String, dynamic> map) {
    return Reacao(userId: map['userId'], emoji: map['emoji']);
  }

  Map<String, dynamic> toMap() {
    return {'userId': userId, 'emoji': emoji};
  }
}
