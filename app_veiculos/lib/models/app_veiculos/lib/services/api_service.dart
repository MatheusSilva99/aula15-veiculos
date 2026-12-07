
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/veiculo.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8080';
  static const String token = 'aula15_token_2026';

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
  };

  static Future<List<Veiculo>> listar() async {
    final resposta = await http.get(
      Uri.parse('$baseUrl/veiculos'),
      headers: headers,
    );

    final dados = jsonDecode(resposta.body) as List;

    return dados.map((e) => Veiculo.fromJson(e)).toList();
  }

  static Future<void> cadastrar(Veiculo veiculo) async {
    await http.post(
      Uri.parse('$baseUrl/veiculos'),
      headers: headers,
      body: jsonEncode(veiculo.toJson()),
    );
  }

  static Future<void> editar(Veiculo veiculo) async {
    await http.put(
      Uri.parse('$baseUrl/veiculos/${veiculo.id}'),
      headers: headers,
      body: jsonEncode(veiculo.toJson()),
    );
  }

  static Future<void> excluir(int id) async {
    await http.delete(
      Uri.parse('$baseUrl/veiculos/$id'),
      headers: headers,
    );
  }
}
