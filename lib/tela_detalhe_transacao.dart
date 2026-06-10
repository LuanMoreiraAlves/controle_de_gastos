import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/data_access_object.dart";
import "package:controle_de_gastos/formato.dart";

// Tela de detalhe que recebe a transação por parâmetro (passagem entre telas).
class TelaDetalheTransacao extends StatelessWidget {
  final Transacao transacao;

  const TelaDetalheTransacao({super.key, required this.transacao});

  void _excluir(BuildContext context) async {
    await DataAccessObject.excluirTransacao(transacao);
    if (!context.mounted) return;
    // retorna true para a tela anterior sinalizar que houve exclusão
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final receita = transacao.ehReceita;
    final cor = receita ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: Text(transacao.descricao),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SizedBox(
          width: 350,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    receita ? Icons.trending_up : Icons.trending_down,
                    color: cor,
                    size: 56,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    transacao.descricao,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Divider(height: 24),
                  _linha("Tipo", receita ? "Receita" : "Despesa"),
                  _linha("Categoria", transacao.categoria),
                  _linha("Data", transacao.data),
                  _linha("Valor", formatarMoeda(transacao.valor)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Voltar"),
                      ),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.red),
                        onPressed: () => _excluir(context),
                        icon: const Icon(Icons.delete),
                        label: const Text("Excluir"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _linha(String rotulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(rotulo,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600)),
          Text(valor, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
