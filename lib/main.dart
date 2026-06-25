import 'package:flutter/material.dart';
import 'pages/tela_clima.dart';

void main() {
  runApp(const ClimaAgoraApp());
}

class ClimaAgoraApp extends StatelessWidget {
  const ClimaAgoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clima Agora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey.shade100,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: false,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.blue.shade100,
          labelStyle: const TextStyle(fontSize: 12),
        ),
      ),
      home: const PaginaInicial(),
    );
  }
}

class PaginaInicial extends StatelessWidget {
  const PaginaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('☀️ Clima Agora'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Sobre o app',
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Clima Agora',
                applicationVersion: '1.0.0',
                applicationIcon: const Text('☀️', style: TextStyle(fontSize: 32)),
                children: const [
                  Text(
                    'Aplicativo de clima responsivo desenvolvido como atividade prática de Flutter.\n\n'
                    'Adapta-se automaticamente a celular, tablet e desktop.',
                  ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: const TelaClima(),
    );
  }
}