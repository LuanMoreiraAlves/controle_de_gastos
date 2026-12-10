# Controle de Gastos

App Flutter de finanças pessoais. Você cadastra receitas e despesas por categoria, acompanha o saldo e vê num gráfico de pizza para onde o dinheiro está indo. Os dados ficam salvos no próprio aparelho, em SQLite.

<p align="center">
  <img src="docs/prints/resumo.png" width="250" alt="Aba Resumo: saldo, receitas, despesas e gráfico de despesas por categoria">
  <img src="docs/prints/transacoes.png" width="250" alt="Aba Transações: lista de receitas e despesas">
  <img src="docs/prints/nova-transacao.png" width="250" alt="Formulário de nova transação">
</p>
<p align="center"><sub>Telas com dados de exemplo.</sub></p>

## Funcionalidades

- **Resumo:** saldo atual, total de receitas e de despesas, com animação no cartão de saldo
- **Gráfico de despesas por categoria** (fl_chart)
- **Lista de transações** com tela de detalhe de cada uma
- **Cadastro e exclusão** de receitas e despesas, com categoria, valor e data
- Valores e datas no formato brasileiro (R$, dd/mm/aaaa)

## Stack

- Flutter e Dart 3
- [sqflite](https://pub.dev/packages/sqflite) para persistência local em SQLite
- [fl_chart](https://pub.dev/packages/fl_chart) para os gráficos
- [intl](https://pub.dev/packages/intl) para moeda e datas

## Estrutura

```text
lib/
├── main.dart                     # ponto de entrada
├── controle_gastos_app.dart      # MaterialApp e tema
├── tela_principal.dart           # estado central + BottomNavigationBar
├── tela_resumo.dart              # aba de resumo (saldo + gráfico)
├── tela_transacoes.dart          # aba com a lista de transações
├── tela_nova_transacao.dart      # formulário de cadastro
├── tela_detalhe_transacao.dart   # detalhe de uma transação
├── cartao_saldo.dart             # componente do saldo
├── grafico_categorias.dart       # gráfico de pizza por categoria
├── item_transacao.dart           # item da lista
├── transacao.dart                # modelo
├── data_access_object.dart       # acesso ao SQLite (CRUD)
└── formato.dart                  # formatação de moeda e data
```

## Como rodar

Pré-requisito: [Flutter](https://docs.flutter.dev/get-started/install) instalado.

```bash
flutter pub get
flutter run
```

Roda em Android e iOS. O sqflite não funciona na web.

---

Projeto feito para a disciplina de Sistemas Móveis do curso de Análise e Desenvolvimento de Sistemas (Unimar).
