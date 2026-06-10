import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/cartao_saldo.dart";
import "package:controle_de_gastos/grafico_categorias.dart";

// Aba "Resumo": cartão de saldo animado + gráfico de pizza (fl_chart).
class TelaResumo extends StatelessWidget {
  final List<Transacao> transacoes;
  final double saldo;
  final double receitas;
  final double despesas;

  const TelaResumo({
    super.key,
    required this.transacoes,
    required this.saldo,
    required this.receitas,
    required this.despesas,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CartaoSaldo(
            saldo: saldo,
            receitas: receitas,
            despesas: despesas,
          ),
          const Divider(),
          GraficoCategorias(transacoes: transacoes),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
