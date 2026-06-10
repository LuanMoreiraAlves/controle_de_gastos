# Controle de Gastos

Aplicativo Flutter de controle de gastos pessoais. Permite cadastrar receitas e
despesas por categoria, visualizar o saldo, o total de receitas/despesas e a
distribuição dos gastos em um gráfico de pizza. Os dados são persistidos em
banco de dados local (SQLite via `sqflite`).

## Requisitos atendidos (Trabalho P2)

- **Navegação entre telas (3+) com passagem de parâmetros**: Resumo, Transações,
  Nova Transação e Detalhe da Transação. A tela de detalhe recebe o objeto
  `Transacao` por parâmetro (`Navigator.push`).
- **Banco de dados local**: SQLite com `sqflite`, operações CRUD em
  `data_access_object.dart`.
- **Componentes com estado (Stateful)**: `TelaPrincipal` e `TelaNovaTransacao`.
- **Componente de navegação**: `BottomNavigationBar` no `Scaffold`
  (abas Resumo/Transações). Também há animação com `AnimatedContainer` no
  cartão de saldo.
- **Biblioteca do pub.dev**: `fl_chart` (gráfico de pizza) e `intl`
  (formatação de moeda e data) — nenhuma é de banco de dados ou API.
- **Componentes em arquivos separados com parâmetros**: `CartaoSaldo`,
  `ItemTransacao` e `GraficoCategorias`.

