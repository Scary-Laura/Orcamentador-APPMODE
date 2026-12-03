import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/transacao.dart';

class TransacaoRepository {
  // Chave única para identificar nossos dados no armazenamento.
  static const String _chave = 'transacoes_salvas';

  /// Carrega a lista de transações salvas.
  /// Retorna uma lista vazia se não houver nada salvo ainda.
  Future<List<Transacao>> carregarTransacoes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_chave);

    if (jsonString == null) {
      return [];
    }

    // Decodifica a String JSON para uma List<dynamic>.
    final List<dynamic> decodedList = jsonDecode(jsonString) as List<dynamic>;
    // Converte cada item (um Map) para um objeto Transacao.
    return decodedList
        .map((item) => Transacao.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Salva a lista completa de transações, substituindo a anterior.
  Future<void> salvarTransacoes(List<Transacao> transacoes) async {
    final prefs = await SharedPreferences.getInstance();
    // Converte cada objeto Transacao para um Map e, em seguida,
    // a lista inteira para uma única String JSON.
    final String jsonString = jsonEncode(
      transacoes.map((t) => t.toJson()).toList(),
    );
    await prefs.setString(_chave, jsonString);
  }
}