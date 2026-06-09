// Pacote principal do Flutter para criar interfaces com Material Design.
import 'package:flutter/material.dart';

// Arquivos do proprio projeto agrupados por responsabilidade.
import 'models/index.dart';
import 'screens/index.dart';
import 'services/index.dart';
import 'utils/index.dart';

/// Ponto de entrada do aplicativo.
void main() async {
  // Prepara o Flutter antes de usar recursos assincronos, como o armazenamento.
  WidgetsFlutterBinding.ensureInitialized();

  // Carrega os dados salvos antes de exibir a primeira tela.
  await StorageService.instance.init();

  // Inicializa o widget principal do app.
  runApp(const UniAgendaApp());
}

/// Configura o aplicativo inteiro: tema, rotas e tela inicial.
class UniAgendaApp extends StatelessWidget {
  const UniAgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniAgenda',
      debugShowCheckedModeBanner: false,
      // Tema visual usado por todas as telas do aplicativo.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          centerTitle: true,
        ),
      ),
      // Tela principal exibida quando o app abre.
      home: const MainScreen(),
      // Rotas nomeadas para navegar para telas especificas.
      routes: {
        TarefaDetalheScreen.routeName: (context) {
          // Recupera a tarefa enviada como argumento ao abrir a rota.
          final tarefa = ModalRoute.of(context)?.settings.arguments as Tarefa;
          return TarefaDetalheScreen(tarefa: tarefa);
        },
      },
    );
  }
}

/// Tela base que alterna entre Inicio, Disciplinas, Tarefas e Calendario.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

/// Guarda qual aba esta selecionada e monta a navegacao inferior.
class _MainScreenState extends State<MainScreen> {
  // Indice da tela atualmente aberta no menu inferior.
  int _selectedIndex = 0;

  // Titulos mostrados no AppBar conforme a aba selecionada.
  static const _titles = [
    'Inicio',
    'Disciplinas',
    'Tarefas',
    'Calendario',
  ];

  // Lista de telas que o usuario pode acessar pelo BottomNavigationBar.
  final _screens = const [
    HomeScreen(),
    DisciplinasScreen(),
    TarefasScreen(),
    CalendarioScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      // Exibe a tela correspondente ao indice selecionado.
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey.shade600,
        // Atualiza o indice e redesenha a tela ao tocar em uma aba.
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Disc.'),
          BottomNavigationBarItem(icon: Icon(Icons.check_circle), label: 'Tarefas'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Calendario'),
        ],
      ),
    );
  }
}
