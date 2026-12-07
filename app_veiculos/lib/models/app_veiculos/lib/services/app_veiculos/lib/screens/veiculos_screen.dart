
import 'package:flutter/material.dart';
import '../models/veiculo.dart';
import '../services/api_service.dart';

class VeiculosScreen extends StatefulWidget {
  const VeiculosScreen({super.key});

  @override
  State<VeiculosScreen> createState() => _VeiculosScreenState();
}

class _VeiculosScreenState extends State<VeiculosScreen> {
  final marcaController = TextEditingController();
  final modeloController = TextEditingController();
  final anoController = TextEditingController();

  List<Veiculo> veiculos = [];

  @override
  void initState() {
    super.initState();
    carregarVeiculos();
  }

  Future<void> carregarVeiculos() async {
    final dados = await ApiService.listar();

    if (!mounted) return;

    setState(() {
      veiculos = dados;
    });
  }

  void abrirFormulario({Veiculo? veiculo}) {
    marcaController.text = veiculo?.marca ?? '';
    modeloController.text = veiculo?.modelo ?? '';
    anoController.text = veiculo?.ano.toString() ?? '';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          veiculo == null ? 'Cadastrar veículo' : 'Editar veículo',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: marcaController,
              decoration: const InputDecoration(
                labelText: 'Marca',
              ),
            ),
            TextField(
              controller: modeloController,
              decoration: const InputDecoration(
                labelText: 'Modelo',
              ),
            ),
            TextField(
              controller: anoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Ano',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final novo = Veiculo(
                id: veiculo?.id,
                marca: marcaController.text,
                modelo: modeloController.text,
                ano: int.tryParse(anoController.text) ?? 0,
              );

              if (veiculo == null) {
                await ApiService.cadastrar(novo);
              } else {
                await ApiService.editar(novo);
              }

              if (!context.mounted) return;

              Navigator.pop(context);
              await carregarVeiculos();
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  Future<void> removerVeiculo(int id) async {
    await ApiService.excluir(id);
    await carregarVeiculos();
  }

  @override
  void dispose() {
    marcaController.dispose();
    modeloController.dispose();
    anoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Veículos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: veiculos.length,
        itemBuilder: (context, index) {
          final veiculo = veiculos[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                '${veiculo.marca} ${veiculo.modelo}',
              ),
              subtitle: Text('Ano: ${veiculo.ano}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () =>
                        abrirFormulario(veiculo: veiculo),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () =>
                        removerVeiculo(veiculo.id!),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
