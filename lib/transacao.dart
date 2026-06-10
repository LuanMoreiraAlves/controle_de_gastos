class Transacao {
  int id;
  String descricao;
  double valor;
  String categoria;
  String tipo; // "receita" ou "despesa"
  String data; // formato dd/MM/yyyy

  Transacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.categoria,
    required this.tipo,
    required this.data,
  });

  bool get ehReceita => tipo == "receita";

  factory Transacao.fromMap(Map<String, dynamic> map) {
    return Transacao(
      id: map["id"],
      descricao: map["descricao"],
      valor: (map["valor"] as num).toDouble(),
      categoria: map["categoria"],
      tipo: map["tipo"],
      data: map["data"],
    );
  }
}

// categorias disponíveis para classificar as transações
List<String> categoriasDespesa = [
  "Alimentação",
  "Transporte",
  "Moradia",
  "Lazer",
  "Saúde",
  "Educação",
  "Outros",
];

List<String> categoriasReceita = [
  "Salário",
  "Freelance",
  "Investimentos",
  "Outros",
];
