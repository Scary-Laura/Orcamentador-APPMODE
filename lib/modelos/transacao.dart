enum TipoTransacao { receita, despesa }

class Transacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoTransacao tipo;
  final String categoria;
  final DateTime data;

  // __init__
  Transacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
    DateTime? data,
  }) : data = data ?? DateTime.now();

  // for edits 
  Transacao copyWith({
    int? id,
    String? descricao,
    double? valor,
    TipoTransacao? tipo,
    String? categoria,
    DateTime? data,
  }) {
    return Transacao(id: id ?? this.id,
                     descricao: descricao ?? this.descricao, 
                     valor: valor ?? this.valor, 
                     tipo: tipo ?? this.tipo, 
                     categoria: categoria ?? this.categoria);
  }


  @override
  String toString() => 'Transacao($id, $descricao, $valor)';

  // TO JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'descricao': descricao,
      'valor': valor,
      // O enum é salvo como String para legibilidade no JSON salvo.
      'tipo': tipo.name,
      'categoria': categoria,
      // DateTime precisa ser convertida para String (formato ISO 8601).
      'data': data.toIso8601String(),
    };
  }

  // FROM JSON
  factory Transacao.fromJson(Map<String, dynamic> json) {
    return Transacao(
      id: json['id'] as int,
      descricao: json['descricao'] as String,
      valor: (json['valor'] as num).toDouble(),
      // Converte a String de volta para o enum.
      tipo: TipoTransacao.values.byName(json['tipo'] as String),
      categoria: json['categoria'] as String,
      // Converte a String ISO 8601 de volta para DateTime.
      data: DateTime.parse(json['data'] as String),
    );
  }
}