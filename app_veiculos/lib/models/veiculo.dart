
class Veiculo {
  final int? id;
  final String marca;
  final String modelo;
  final int ano;

  Veiculo({
    this.id,
    required this.marca,
    required this.modelo,
    required this.ano,
  });

  factory Veiculo.fromJson(Map<String, dynamic> json) {
    return Veiculo(
      id: json['id'],
      marca: json['marca'],
      modelo: json['modelo'],
      ano: json['ano'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'marca': marca,
      'modelo': modelo,
      'ano': ano,
    };
  }
}
