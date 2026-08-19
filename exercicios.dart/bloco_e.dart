// Bloco E

void main() {
  e1();
  e2();
  e3();
  e4();
  e5();
  e6();
  e7();
}

// E1
void e1() {
  List<String> culturas = ['soja', 'milho', 'sorgo'];
  culturas.add('feijão');
  culturas.remove('sorgo');

  print('--- E1 ---');
  print('Tamanho: ${culturas.length}');
  print('Primeiro: ${culturas.first}');
  print('Último: ${culturas.last}');
}

// E2 
void e2() {
  List<String> listaComRepeticao = ['soja', 'milho', 'soja', 'sorgo', 'milho'];
  Set<String> conjunto = listaComRepeticao.toSet();

  print('--- E2 ---');
  print('Lista (${listaComRepeticao.length} itens): $listaComRepeticao');
  print('Conjunto (${conjunto.length} itens): $conjunto');
}

// E3 
void e3() {
  Map<String, double> cotacoes = {
    'soja': 128.40,
    'milho': 62.10,
  };

  cotacoes['sorgo'] = 55.30;

  print('--- E3 ---');
  print('Cotação da soja: ${cotacoes['soja']}');
  print('Cotação de cultura inexistente (café): ${cotacoes['café']}');
  // Quando a chave não existe, o operador [] devolve null, sem lançar
  // erro — por isso o tipo do valor consultado é double?.
}

// E4 
void e4() {
  Map<String, double> cotacoes = {
    'soja': 128.40,
    'milho': 62.10,
    'sorgo': 55.30,
  };

  print('--- E4 ---');
  for (var entrada in cotacoes.entries) {
    String valorFormatado =
        entrada.value.toStringAsFixed(2).replaceAll('.', ',');
    print('${entrada.key}: R\$ $valorFormatado');
  }
}

// E5 
void e5() {
  const double alqueireGoiano = 4.84;
  List<double> areas = [45.0, 20.0, 80.0, 15.0, 60.0];

  double totalAlqueires = areas
      .where((area) => area > 30)
      .map((area) => area / alqueireGoiano)
      .fold(0.0, (soma, alqueires) => soma + alqueires);

  print('--- E5 ---');
  print('Total em alqueires (áreas > 30 ha): '
      '${totalAlqueires.toStringAsFixed(2)}');
}

// E6
void e6() {
  List<double> areas = [45.0, 20.0, 80.0, 15.0, 60.0];

  bool algumAcimaDe40 = areas.any((area) => area > 40);
  bool todosAcimaDe10 = areas.every((area) => area > 10);
  double primeiroAbaixoDe20 = areas.firstWhere((area) => area < 20);

  print('--- E6 ---');
  print('Algum talhão acima de 40 ha? $algumAcimaDe40');
  print('Todos têm mais de 10 ha? $todosAcimaDe10');
  print('Primeiro abaixo de 20 ha: $primeiroAbaixoDe20');
}

// E7
void e7() {
  List<double> areas = [45.0, 20.0, 80.0, 15.0, 60.0];

  areas.sort((a, b) => b.compareTo(a));
  print('--- E7 ---');
  print('Maior para o menor: $areas');

  areas.sort((a, b) => a.compareTo(b));
  print('Menor para o maior: $areas');
}
