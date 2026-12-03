import 'package:material_ui/material_ui.dart';
import '../dados/transacoes_mock.dart';
import '../modelos/transacao.dart';

class FormularioScreen extends StatefulWidget {
  final Transacao? transacao; // null = cadastro
  const FormularioScreen({super.key, this.transacao});
  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descricaoCtrl = TextEditingController();
  final _valorCtrl = TextEditingController();
  final _categoriaCtrl = TextEditingController();
  TipoTransacao _tipo = TipoTransacao.despesa;
  DateTime _data = DateTime.now();

  @override
  void initState() {
  super.initState();
  final t = widget.transacao;
  if (t != null) {
    _descricaoCtrl.text = t.descricao;
    _valorCtrl.text = t.valor.toStringAsFixed(2).replaceAll('.', ',');
    _categoriaCtrl.text = t.categoria;
    _tipo = t.tipo;
    _data = t.data;
  }
}

  @override
  void dispose() {
    _descricaoCtrl.dispose();
    _valorCtrl.dispose();
    _categoriaCtrl.dispose();
    super.dispose();
  }

  Future<void> _escolherData() async {
    final escolhida = await showDatePicker(
      context: context,
      initialDate: _data,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (escolhida != null) setState(() => _data = escolhida);
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    final nova = Transacao(
      id: widget.transacao?.id ?? gerarProximoId(),
      descricao: _descricaoCtrl.text.trim(),
      valor: double.parse(_valorCtrl.text.replaceAll(',', '.')),
      tipo: _tipo,
      categoria: _categoriaCtrl.text.trim(),
      data: _data,
    );

    if (widget.transacao == null) {
      transacoes.add(nova);
    } else {
      final index = transacoes.indexWhere((t) => t.id == widget.transacao!.id);
      transacoes[index] = nova; // ou widget.transacao!.copyWith(...)
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.transacao == null ? 'Nova transação' : 'Editar transação'),),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _descricaoCtrl,
              decoration: const InputDecoration(labelText: 'Descrição'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _valorCtrl,
              decoration: const InputDecoration(labelText: 'Valor'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              validator: (v) {
                final n = double.tryParse(v?.replaceAll(',', '.') ?? '');
                if (n == null) return 'Valor inválido';
                if (n <= 0) return 'Deve ser maior que zero';
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TipoTransacao>(
              initialValue: _tipo,
              decoration: const InputDecoration(labelText: 'Tipo'),
              items: const [
                DropdownMenuItem(
                    value: TipoTransacao.receita, child: Text('Receita')),
                DropdownMenuItem(
                    value: TipoTransacao.despesa, child: Text('Despesa')),
              ],
              onChanged: (v) => setState(() => _tipo = v!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _categoriaCtrl,
              decoration: const InputDecoration(labelText: 'Categoria'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Data'),
              subtitle: Text(
                  '${_data.day.toString().padLeft(2, '0')}/'
                  '${_data.month.toString().padLeft(2, '0')}/${_data.year}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: _escolherData,
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _salvar, child: const Text('Salvar')),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
  }
}