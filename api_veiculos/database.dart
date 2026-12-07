
import 'package:sqlite3/sqlite3.dart';

class DatabaseService {
  late final Database db;

  DatabaseService() {
    db = sqlite3.open('veiculos.db');

    db.execute('''
      CREATE TABLE IF NOT EXISTS veiculos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        marca TEXT NOT NULL,
        modelo TEXT NOT NULL,
        ano INTEGER NOT NULL
      )
    ''');
  }

  List<Map<String, dynamic>> listar() {
    final resultado = db.select('SELECT * FROM veiculos');
    return resultado.map((e) => e).toList();
  }

  void cadastrar(String marca, String modelo, int ano) {
    db.execute(
      'INSERT INTO veiculos (marca, modelo, ano) VALUES (?, ?, ?)',
      [marca, modelo, ano],
    );
  }

  void editar(int id, String marca, String modelo, int ano) {
    db.execute(
      'UPDATE veiculos SET marca = ?, modelo = ?, ano = ? WHERE id = ?',
      [marca, modelo, ano, id],
    );
  }

  void excluir(int id) {
    db.execute(
      'DELETE FROM veiculos WHERE id = ?',
      [id],
    );
  }
}
