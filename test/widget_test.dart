import "package:flutter_test/flutter_test.dart";

import "package:controle_de_gastos/controle_gastos_app.dart";

void main() {
  testWidgets("App inicializa sem erros", (WidgetTester tester) async {
    await tester.pumpWidget(ControleGastosApp());
    expect(find.text("Controle de Gastos"), findsWidgets);
  });
}
