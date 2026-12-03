import 'package:material_ui/material_ui.dart';
import '../dados/transacao_repository.dart';
import '../modelos/transacao.dart';
import 'formulario.dart';

class ListaScreen extends StatefulWidget {
  final List<Transacao> transacoes;
  final TransacaoRepository repository;

  const ListaScreen({
    super.key,
    required this.transacoes,
    required this.repository,
  });

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  late List<Transacao> _transacoes;

  @override
  void initState() {
    super.initState();
    _transacoes = widget.transacoes;
  }

  List<Transacao> get _transacoesOrdenadas {
    final copia = List<Transacao>.from(_transacoes);
    copia.sort((a, b) => b.data.compareTo(a.data)); // desc: mais recente primeiro
    return copia;
}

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
      setState(() {
        _transacoes.removeWhere((x) => x.id == t.id);
      });
      await widget.repository.salvarTransacoes(_transacoes);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transações')),
      floatingActionButton: FloatingActionButton( // RENDERIZADOR 
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FormularioScreen(
                transacoes: _transacoes,
                repository: widget.repository,
              ),
            ),
          );
          // Ao voltar do formulário, a lista pode ter sido alterada.
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
      body: _transacoesOrdenadas.isEmpty
          ? const Center(child: Text('Nenhuma transação cadastrada.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _transacoesOrdenadas.length,
              itemBuilder: (context, index) {
                final t = _transacoesOrdenadas[index];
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
                                builder: (_) => FormularioScreen(
                                  transacoes: _transacoes,
                                  repository: widget.repository,
                                ),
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