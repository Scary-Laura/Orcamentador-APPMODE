import 'package:material_ui/material_ui.dart';
import '../dados/transacoes_mock.dart';
import '../modelos/transacao.dart';
import 'lista.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double get _totalReceitas => transacoes
      .where((t) => t.tipo == TipoTransacao.receita)
      .fold(0.0, (s, t) => s + t.valor);

  double get _totalDespesas => transacoes
      .where((t) => t.tipo == TipoTransacao.despesa)
      .fold(0.0, (s, t) => s + t.valor);

  double get _saldo => _totalReceitas - _totalDespesas;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Controle de Gastos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _cardResumo('Saldo', _saldo,
                _saldo >= 0 ? Colors.green : Colors.red),
            const SizedBox(height: 12),
            _cardResumo('Receitas', _totalReceitas, Colors.blue),
            const SizedBox(height: 12),
            _cardResumo('Despesas', _totalDespesas, Colors.orange),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListaScreen()),
                );
                setState(() {}); // recalcula ao voltar da lista
              },
              child: const Text('Ver transações'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardResumo(String titulo, double valor, Color cor) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(titulo,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w500)),
            Text('R\$ ${valor.toStringAsFixed(2)}',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: cor)),
          ],
        ),
      ),
    );
  }
}