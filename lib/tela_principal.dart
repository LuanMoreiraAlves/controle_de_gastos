import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/data_access_object.dart";
import "package:controle_de_gastos/tela_resumo.dart";
import "package:controle_de_gastos/tela_transacoes.dart";
import "package:controle_de_gastos/tela_nova_transacao.dart";

// Tela raiz com BottomNavigationBar (requisito de componente).
// Mantém o estado central das transações e repassa para as abas.
class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<StatefulWidget> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int _indiceAtual = 0;
  List<Transacao> _transacoes = [];

  @override
  void initState() {
    super.initState();
    _atualizarLista();
  }

  void _atualizarLista() async {
    final dados = await DataAccessObject.obterTransacoes();
    setState(() {
      _transacoes = dados;
    });
  }

  double get _receitas => _transacoes
      .where((t) => t.ehReceita)
      .fold(0.0, (soma, t) => soma + t.valor);

  double get _despesas => _transacoes
      .where((t) => !t.ehReceita)
      .fold(0.0, (soma, t) => soma + t.valor);

  double get _saldo => _receitas - _despesas;

  void _abrirNovaTransacao() async {
    // navegação para a tela de cadastro; ao retornar, recarrega a lista
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TelaNovaTransacao()),
    );
    _atualizarLista();
  }

  @override
  Widget build(BuildContext context) {
    // troca o corpo da tela conforme a aba selecionada na barra inferior
    final List<Widget> telas = [
      TelaResumo(
        transacoes: _transacoes,
        saldo: _saldo,
        receitas: _receitas,
        despesas: _despesas,
      ),
      TelaTransacoes(
        transacoes: _transacoes,
        aoAtualizar: _atualizarLista,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Controle de Gastos"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: telas[_indiceAtual],
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirNovaTransacao,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (indice) {
          setState(() {
            _indiceAtual = indice;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: "Resumo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Transações",
          ),
        ],
      ),
    );
  }
}
