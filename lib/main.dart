import 'package:material_ui/material_ui.dart';
import 'dados/transacao_repository.dart';
import 'modelos/transacao.dart';
import 'telas/home.dart';

Future<void> main() async {
  // Necessário antes de usar plugins (como shared_preferences) antes do runApp.
  WidgetsFlutterBinding.ensureInitialized();

  final repository = TransacaoRepository();
  // Carrega os dados salvos (ou uma lista vazia na primeira execução).
  final List<Transacao> transacoesIniciais = await repository.carregarTransacoes();

  runApp(MeuApp(
    transacoesIniciais: transacoesIniciais,
    repository: repository,
  ));
}

class MeuApp extends StatelessWidget {
  final List<Transacao> transacoesIniciais;
  final TransacaoRepository repository;

  const MeuApp({
    super.key,
    required this.transacoesIniciais,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de Gastos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      // Passa a lista e o repositório para a Home.
      home: HomeScreen(
        transacoesIniciais: transacoesIniciais,
        repository: repository,
      ),
    );
  }
}