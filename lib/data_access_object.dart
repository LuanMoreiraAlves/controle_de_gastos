import "package:flutter/material.dart";
import "package:controle_de_gastos/transacao.dart";
import "package:sqflite/sqflite.dart" as sql;

class DataAccessObject {

  static Future<void> criarTabelas(sql.Database database) async {
    await database.execute("""
      CREATE TABLE transacao (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        descricao TEXT NOT NULL,
        valor REAL NOT NULL,
        categoria TEXT NOT NULL,
        tipo TEXT NOT NULL,
        data TEXT NOT NULL
      );
    """);
    // registros de exemplo para a primeira execução
    await database.execute("""
      INSERT INTO transacao (descricao, valor, categoria, tipo, data)
      VALUES ('Salário', 3500.00, 'Salário', 'receita', '01/06/2026');
    """);
    await database.execute("""
      INSERT INTO transacao (descricao, valor, categoria, tipo, data)
      VALUES ('Mercado', 420.50, 'Alimentação', 'despesa', '03/06/2026');
    """);
    await database.execute("""
      INSERT INTO transacao (descricao, valor, categoria, tipo, data)
      VALUES ('Uber', 38.90, 'Transporte', 'despesa', '05/06/2026');
    """);
    await database.execute("""
      INSERT INTO transacao (descricao, valor, categoria, tipo, data)
      VALUES ('Aluguel', 1200.00, 'Moradia', 'despesa', '05/06/2026');
    """);
    await database.execute("""
      INSERT INTO transacao (descricao, valor, categoria, tipo, data)
      VALUES ('Cinema', 60.00, 'Lazer', 'despesa', '07/06/2026');
    """);
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      "controledegastos.db",
      version: 1,
      onCreate: (sql.Database database, int versao) async {
        await criarTabelas(database);
      },
    );
  }

  // C: Create
  static Future<int> incluirTransacao(Transacao transacao) async {
    final db = await DataAccessObject.db();
    final valores = {
      "descricao": transacao.descricao,
      "valor": transacao.valor,
      "categoria": transacao.categoria,
      "tipo": transacao.tipo,
      "data": transacao.data,
    };
    return await db.insert("transacao", valores);
  }

  // R: Read
  static Future<List<Transacao>> obterTransacoes() async {
    final db = await DataAccessObject.db();
    final mapas = await db.query("transacao", orderBy: "id DESC");
    return mapas.map((map) => Transacao.fromMap(map)).toList();
  }

  // U: Update
  static Future<int> alterarTransacao(Transacao transacao) async {
    final db = await DataAccessObject.db();
    final valores = {
      "descricao": transacao.descricao,
      "valor": transacao.valor,
      "categoria": transacao.categoria,
      "tipo": transacao.tipo,
      "data": transacao.data,
    };
    return await db.update(
      "transacao", valores, where: "id = ?", whereArgs: [transacao.id],
    );
  }

  // D: Delete
  static Future<bool> excluirTransacao(Transacao transacao) async {
    final db = await DataAccessObject.db();
    try {
      await db.delete("transacao", where: "id = ?", whereArgs: [transacao.id]);
      return true;
    } catch (erro) {
      debugPrint("Falha na exclusão: $erro");
      return false;
    }
  }
}
