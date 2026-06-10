import "package:flutter/material.dart";
import "package:controle_de_gastos/formato.dart";

// componente reutilizável que recebe parâmetros e exibe o resumo financeiro.
// Usa AnimatedContainer para animar a cor de fundo conforme o saldo fica
// positivo ou negativo (requisito de componente de animação).
class CartaoSaldo extends StatelessWidget {
  final double saldo;
  final double receitas;
  final double despesas;

  const CartaoSaldo({
    super.key,
    required this.saldo,
    required this.receitas,
    required this.despesas,
  });

  @override
  Widget build(BuildContext context) {
    bool positivo = saldo >= 0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: positivo
              ? [Colors.teal.shade700, Colors.teal.shade400]
              : [Colors.red.shade700, Colors.red.shade400],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Saldo atual",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            formatarMoeda(saldo),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _resumoItem(Icons.arrow_upward, "Receitas", receitas),
              _resumoItem(Icons.arrow_downward, "Despesas", despesas),
            ],
          ),
        ],
      ),
    );
  }

  Widget _resumoItem(IconData icone, String rotulo, double valor) {
    return Row(
      children: [
        Icon(icone, color: Colors.white),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(rotulo, style: const TextStyle(color: Colors.white70)),
            Text(
              formatarMoeda(valor),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
