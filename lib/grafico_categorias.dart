import "package:flutter/material.dart";
import "package:fl_chart/fl_chart.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/formato.dart";

// componente que usa a biblioteca fl_chart (pub.dev) para exibir um gráfico
// de pizza com a distribuição das despesas por categoria.
class GraficoCategorias extends StatelessWidget {
  final List<Transacao> transacoes;

  const GraficoCategorias({super.key, required this.transacoes});

  // paleta fixa para as fatias do gráfico
  static const List<Color> _cores = [
    Color(0xFF26A69A),
    Color(0xFFEF5350),
    Color(0xFF42A5F5),
    Color(0xFFFFA726),
    Color(0xFFAB47BC),
    Color(0xFF66BB6A),
    Color(0xFF8D6E63),
  ];

  Map<String, double> _totaisPorCategoria() {
    final Map<String, double> totais = {};
    for (var t in transacoes) {
      if (!t.ehReceita) {
        totais[t.categoria] = (totais[t.categoria] ?? 0) + t.valor;
      }
    }
    return totais;
  }

  @override
  Widget build(BuildContext context) {
    final totais = _totaisPorCategoria();

    if (totais.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Text("Sem despesas para exibir no gráfico."),
      );
    }

    final categorias = totais.keys.toList();
    final double totalGeral = totais.values.fold(0, (a, b) => a + b);

    final List<PieChartSectionData> secoes = [];
    for (int i = 0; i < categorias.length; i++) {
      final valor = totais[categorias[i]]!;
      final porcentagem = (valor / totalGeral) * 100;
      secoes.add(
        PieChartSectionData(
          value: valor,
          color: _cores[i % _cores.length],
          title: "${porcentagem.toStringAsFixed(0)}%",
          radius: 70,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            "Despesas por categoria",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: secoes,
              centerSpaceRadius: 30,
              sectionsSpace: 2,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // legenda do gráfico
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(categorias.length, (i) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 14,
                  height: 14,
                  color: _cores[i % _cores.length],
                ),
                const SizedBox(width: 6),
                Text("${categorias[i]} (${formatarMoeda(totais[categorias[i]]!)})"),
              ],
            );
          }),
        ),
      ],
    );
  }
}
