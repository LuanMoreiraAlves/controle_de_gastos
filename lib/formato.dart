import "package:intl/intl.dart";

// utilitários de formatação usando a biblioteca intl
final NumberFormat _moeda = NumberFormat.currency(locale: "pt_BR", symbol: "R\$");

String formatarMoeda(double valor) {
  return _moeda.format(valor);
}

String formatarData(DateTime data) {
  return DateFormat("dd/MM/yyyy").format(data);
}
