// Bloco C 

void main() {
  c1();
  c2();
  c3();
  c4();
}

// C1 
void c1() {
  int numeroTalhao = 3;
  double area = 42.0;
  String cultura = 'milho';

  print('--- C1 ---');
  print('O Talhão $numeroTalhao tem $area ha plantados com $cultura');
}

// C2 
void c2() {
  double valor = 128.4;
  String valorFormatado = valor.toStringAsFixed(2).replaceAll('.', ',');

  print('--- C2 ---');
  print('Valor: R\$ $valorFormatado');
}

// C3 
void c3() {
  String endereco = '''
Cooperativa Agrícola do Vale de São Patrício
Rodovia GO-154, km 12
Zona Rural — Ceres/GO
CEP 76300-000
''';

  print('--- C3 ---');
  print(endereco);
}

// C4 
void c4() {
  String texto = ' soja , milho , sorgo ';
  List<String> culturas =
      texto.split(',').map((c) => c.trim().toUpperCase()).toList();

  print('--- C4 ---');
  print(culturas);
}
