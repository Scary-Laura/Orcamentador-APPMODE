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
}