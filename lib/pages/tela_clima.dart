import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  static const List<String> categorias = [
    'Ensolarado',
    'Chuvoso',
    'Frio',
    'Quente',
    'Nublado',
    'Vento Forte',
    'Tempestade', // Desafio 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final largura = MediaQuery.of(context).size.width;

          // Definição de breakpoints
          final bool isCelular = largura < 600;
          final bool isTablet = largura >= 600 && largura < 900;
          final bool isDesktop = largura >= 900;

          final String dispositivo = isCelular
              ? 'Celular'
              : isTablet
                  ? 'Tablet'
                  : 'Desktop';

          // Desafio 3: desktop usa 4 colunas
          final int colunas = isCelular
              ? 1
              : isTablet
                  ? 2
                  : 4;

          // Regra 1: celular mostra só 4 cidades
          final List<CidadeClima> cidadesExibidas =
              isCelular ? cidades.take(4).toList() : cidades;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Banner principal ──────────────────────────────────
                AspectRatio(
                  aspectRatio: isCelular ? 16 / 5 : 16 / 4,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade700, Colors.blue.shade300],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              '☀️ Clima Agora',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 36,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Confira as condições do tempo em diversas cidades.',
                              style: TextStyle(color: Colors.white70, fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ── Regra 2: exibir largura e dispositivo ────────────
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.info_outline, size: 16, color: Colors.blue),
                      const SizedBox(width: 6),
                      Text(
                        'Largura atual: ${largura.toInt()} px  •  Dispositivo: $dispositivo',
                        style: const TextStyle(fontSize: 13, color: Colors.blue),
                      ),
                    ],
                  ),
                ),

                // ── Regra 3: mensagem extra no desktop ───────────────
                if (isDesktop) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: const Text(
                      '🌎 Dados climáticos atualizados em tempo real.',
                      style: TextStyle(color: Colors.green, fontSize: 13),
                    ),
                  ),
                ],

                // ── Desafio 5: card "Cidade em destaque" no celular ──
                if (isCelular) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: Colors.orange.shade50,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          const Text('⭐', style: TextStyle(fontSize: 28)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Cidade em destaque',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                Text(
                                  '${cidades.first.nome} — ${cidades.first.temperatura}°C ${cidades.first.icone}',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // ── Categorias com Wrap ──────────────────────────────
                const Text(
                  'Categorias',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: categorias.map((cat) {
                    return Chip(
                      label: Text(cat, style: const TextStyle(fontSize: 12)),
                      backgroundColor: Colors.blue.shade100,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                // ── Regra 4: botão apenas no tablet ─────────────────
                if (isTablet) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Previsão para 7 dias em breve!')),
                        );
                      },
                      icon: const Icon(Icons.calendar_today),
                      label: const Text('Ver previsão para 7 dias'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // ── Layout principal: cidades + painel ───────────────
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: AreaCidades(cidades: cidadesExibidas, colunas: colunas),
                      ),
                      const SizedBox(width: 16),
                      const SizedBox(
                        width: 240,
                        child: PainelInformacoes(),
                      ),
                    ],
                  )
                else
                  Column(
                    children: [
                      AreaCidades(cidades: cidadesExibidas, colunas: colunas),
                      const SizedBox(height: 16),
                      const PainelInformacoes(),
                    ],
                  ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}