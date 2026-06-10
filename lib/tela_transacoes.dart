import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/item_transacao.dart";
import "package:controle_de_gastos/tela_detalhe_transacao.dart";

// Aba "Transações": lista todas as transações e navega para o detalhe.
class TelaTransacoes extends StatelessWidget {
  final List<Transacao> transacoes;
  final VoidCallback aoAtualizar;

  const TelaTransacoes({
    super.key,
    required this.transacoes,
    required this.aoAtualizar,
  });

  @override
  Widget build(BuildContext context) {
    if (transacoes.isEmpty) {
      return const Center(child: Text("Nenhuma transação cadastrada."));
    }

    return ListView.builder(
      itemCount: transacoes.length,
      itemBuilder: (context, index) {
        return ItemTransacao(
          transacao: transacoes[index],
          aoTocar: () async {
            // passagem de parâmetro para a tela de detalhe
            final excluido = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TelaDetalheTransacao(
                  transacao: transacoes[index],
                ),
              ),
            );
            if (excluido == true) {
              aoAtualizar();
            }
          },
        );
      },
    );
  }
}
