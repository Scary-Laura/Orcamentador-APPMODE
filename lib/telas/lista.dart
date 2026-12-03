import 'package:material_ui/material_ui.dart';
import '../dados/transacoes_mock.dart';
import '../modelos/transacao.dart';
import 'formulario.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});
  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  Future<void> _confirmarExclusao(Transacao t) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir transação'),
        content: Text('Deseja excluir "${t.descricao}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmou == true) {
      setState(() => transacoes.removeWhere((x) => x.id == t.id));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transações')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormularioScreen()),
          );
          setState(() {}); // re-renderiza a lista ao voltar
        },
        child: const Icon(Icons.add),
      ),
      body: transacoes.isEmpty
          ? const Center(child: Text('Nenhuma transação cadastrada.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: transacoes.length,
              itemBuilder: (context, index) {
                final t = transacoes[index];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      t.tipo == TipoTransacao.receita
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      color: t.tipo == TipoTransacao.receita
                          ? Colors.green
                          : Colors.red,
                    ),
                    title: Text(t.descricao),
                    subtitle: Text(
                        '${t.categoria} • ${_formatarData(t.data)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'R\$ ${t.valor.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: t.tipo == TipoTransacao.receita
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                        IconButton( // EDIÇÃO
                          icon: const Icon(Icons.edit),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FormularioScreen(transacao: t),
                              ),
                            );
                            setState(() {});
                          },
                        ),
                        IconButton( // DELEÇÃO
                          icon: const Icon(Icons.delete),
                          onPressed: () => _confirmarExclusao(t),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  String _formatarData(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
      '${d.month.toString().padLeft(2, '0')}/${d.year}';
}