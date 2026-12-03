import 'package:v2/modelos/transacao.dart';
import 'dart:math';


List<Transacao> transacoes =[
  Transacao(id: 1, descricao: 'Lanche', valor: 61.70, tipo: TipoTransacao.despesa, categoria: 'Comida', data: DateTime(2026, 7, 1)),
  Transacao(id: 2, descricao: 'Férias', valor: 7677.32  , tipo: TipoTransacao.receita, categoria: 'Salario', data: DateTime(2026, 7, 1)),
  Transacao(id: 3, descricao: 'Mercado', valor: 53.71, tipo: TipoTransacao.despesa, categoria: 'Comida', data: DateTime(2026, 7, 2)),
  Transacao(id: 4, descricao: 'Farmácia', valor: 19.99, tipo: TipoTransacao.despesa, categoria: 'Saúde', data: DateTime(2026, 7, 2)),
  Transacao(id: 5, descricao: 'Presente', valor: 300.00 , tipo: TipoTransacao.receita, categoria: 'Outros', data: DateTime(2026, 8, 7))
];


int gerarProximoId() {
  if (transacoes.isEmpty) return 1;
  return transacoes.map((t) => t.id).reduce(max) + 1;
}