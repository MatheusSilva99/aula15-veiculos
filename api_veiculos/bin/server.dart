
import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

import '../lib/database.dart';
import '../lib/auth.dart';

final banco = DatabaseService();

Response jsonResponse(Object data, {int status = 200}) {
  return Response(
    status,
    body: jsonEncode(data),
    headers: {'Content-Type': 'application/json'},
  );
}

final router = Router();

router.post('/login', (Request request) {
  return jsonResponse({
    'token': AuthService.token,
  });
});

router.get('/veiculos', (Request request) {
  if (!AuthService.validar(request.headers['authorization'])) {
    return jsonResponse({'erro': 'Token inválido'}, status: 401);
  }

  return jsonResponse(banco.listar());
});

router.post('/veiculos', (Request request) async {
  if (!AuthService.validar(request.headers['authorization'])) {
    return jsonResponse({'erro': 'Não autorizado'}, status: 401);
  }

  final dados = jsonDecode(await request.readAsString());

  banco.cadastrar(
    dados['marca'],
    dados['modelo'],
    dados['ano'],
  );

  return jsonResponse(
    {'mensagem': 'Veículo cadastrado'},
    status: 201,
  );
});

router.put('/veiculos/<id>', (Request request, String id) async {
  if (!AuthService.validar(request.headers['authorization'])) {
    return jsonResponse({'erro': 'Não autorizado'}, status: 401);
  }

  final dados = jsonDecode(await request.readAsString());

  banco.editar(
    int.parse(id),
    dados['marca'],
    dados['modelo'],
    dados['ano'],
  );

  return jsonResponse({'mensagem': 'Veículo atualizado'});
});

router.delete('/veiculos/<id>', (Request request, String id) {
  if (!AuthService.validar(request.headers['authorization'])) {
    return jsonResponse({'erro': 'Não autorizado'}, status: 401);
  }

  banco.excluir(int.parse(id));

  return jsonResponse({'mensagem': 'Veículo excluído'});
});

void main() async {
  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);

  await io.serve(handler, '0.0.0.0', 8080);

  print('Servidor iniciado na porta 8080');
}
