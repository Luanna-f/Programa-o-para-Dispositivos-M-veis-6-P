// Bloco F

void main() {
  f1();
  f2();
  f3();
  f4();
  f5();
}

// F1 
double hectaresParaAlqueires(double hectares) {
  const double alqueireGoiano = 4.84;
  return hectares / alqueireGoiano;
}

double hectaresParaAlqueiresSeta(double hectares) => hectares / 4.84;

void f1() {
  print('--- F1 ---');
  print(hectaresParaAlqueires(50.0).toStringAsFixed(2));
  print(hectaresParaAlqueiresSeta(50.0).toStringAsFixed(2));
}

// F2 
String formatarNumero(double numero, [int casas = 1]) {
  return numero.toStringAsFixed(casas);
}

void f2() {
  print('--- F2 ---');
  print(formatarNumero(63.456));
  print(formatarNumero(63.456, 3));
}

// F3
void descreverTalhao({
  required String nome,
  required double area,
  String cultura = 'não definida',
}) {
  print('Talhão $nome | ${area.toStringAsFixed(1)} ha | cultura: $cultura');
}

void f3() {
  print('--- F3 ---');
  descreverTalhao(nome: 'Talhão 1', area: 25.0, cultura: 'soja');
  descreverTalhao(area: 18.0, nome: 'Talhão 2'); // ordem invertida
}

// F4
void transformarAreas(
    List<double> areas, double Function(double) transformar) {
  List<double> resultado = areas.map(transformar).toList();
  print(resultado);
}

void f4() {
  List<double> areas = [10.0, 20.0, 30.0];

  print('--- F4 ---');
  transformarAreas(areas, (area) => area / 4.84); // hectares -> alqueires
  transformarAreas(areas, (area) => area * 10000); // hectares -> m²
}

// F5
double calcularReceitaBruta({
  required double area,
  required double produtividade,
  required double precoSaca,
}) {
  return area * produtividade * precoSaca;
}

void f5() {
  print('--- F5 ---');
  double receita = calcularReceitaBruta(
    area: 50.0,
    produtividade: 63.0,
    precoSaca: 128.40,
  );
  print('Receita bruta: R\$ ${receita.toStringAsFixed(2)}');
}
