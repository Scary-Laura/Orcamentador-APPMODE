import 'package:material_ui/material_ui.dart';

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});
  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nova transação')),
      body: const Center(child: Text('Formulário (em construção)')),
    );
  }
}