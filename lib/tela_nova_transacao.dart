import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:controle_de_gastos/data_access_object.dart";
import "package:controle_de_gastos/formato.dart";

// Tela de cadastro (Stateful) com formulário para incluir uma transação.
class TelaNovaTransacao extends StatefulWidget {
  const TelaNovaTransacao({super.key});

  @override
  State<StatefulWidget> createState() => _TelaNovaTransacaoState();
}

class _TelaNovaTransacaoState extends State<TelaNovaTransacao> {
  final _descricaoController = TextEditingController();
  final _valorController = TextEditingController();

  String _tipo = "despesa";
  String _categoria = categoriasDespesa.first;
  DateTime _data = DateTime.now();

  // ao trocar o tipo, ajusta a lista de categorias disponíveis
  void _trocarTipo(String novoTipo) {
    setState(() {
      _tipo = novoTipo;
      _categoria = _tipo == "despesa"
          ? categoriasDespesa.first
          : categoriasReceita.first;
    });
  }

  void _selecionarData() async {
    final escolhida = await showDatePicker(
      context: context,
      initialDate: _data,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (escolhida != null) {
      setState(() {
        _data = escolhida;
      });
    }
  }

  void _salvar() async {
    if (_descricaoController.text.isEmpty || _valorController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha todos os campos!")),
      );
      return;
    }

    final nova = Transacao(
      id: 0,
      descricao: _descricaoController.text,
      valor: double.tryParse(_valorController.text.replaceAll(",", ".")) ?? 0.0,
      categoria: _categoria,
      tipo: _tipo,
      data: formatarData(_data),
    );

    await DataAccessObject.incluirTransacao(nova);
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final categorias =
        _tipo == "despesa" ? categoriasDespesa : categoriasReceita;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nova Transação"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // seleção do tipo (despesa ou receita)
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: "despesa", label: Text("Despesa")),
                ButtonSegment(value: "receita", label: Text("Receita")),
              ],
              selected: {_tipo},
              onSelectionChanged: (selecao) => _trocarTipo(selecao.first),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descricaoController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Descrição",
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _valorController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Valor (R\$)",
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _categoria,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Categoria",
              ),
              items: categorias
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (valor) {
                setState(() {
                  _categoria = valor ?? categorias.first;
                });
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text("Data: ${formatarData(_data)}",
                      style: const TextStyle(fontSize: 16)),
                ),
                TextButton.icon(
                  onPressed: _selecionarData,
                  icon: const Icon(Icons.calendar_today),
                  label: const Text("Escolher"),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _salvar,
              child: const Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}
