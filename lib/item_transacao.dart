import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/formato.dart";

// componente de lista que recebe a transação e a ação de toque por parâmetro
class ItemTransacao extends StatelessWidget {
  final Transacao transacao;
  final VoidCallback aoTocar;

  const ItemTransacao({
    super.key,
    required this.transacao,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    bool receita = transacao.ehReceita;
    Color cor = receita ? Colors.green : Colors.red;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: cor.withValues(alpha: 0.15),
        child: Icon(
          receita ? Icons.trending_up : Icons.trending_down,
          color: cor,
        ),
      ),
      title: Text(transacao.descricao),
      subtitle: Text("${transacao.categoria} • ${transacao.data}"),
      trailing: Text(
        "${receita ? "+" : "-"} ${formatarMoeda(transacao.valor)}",
        style: TextStyle(color: cor, fontWeight: FontWeight.bold),
      ),
      onTap: aoTocar,
    );
  }
}
