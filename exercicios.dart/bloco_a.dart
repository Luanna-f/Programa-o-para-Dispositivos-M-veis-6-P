// Bloco A 

void main() {
  a1();
  a2();
  a3();
  a4();
  a5();
}

// A1 
void a1() {
  String produtor = 'luanna fernandes';
  String cidade = 'Ceres';
  double areaHectares = 58.5;
  int anoSafra = 2026;

  print('--- A1 ---');
  print('Produtor: $produtor | Cidade: $cidade | Área: $areaHectares ha | '
      'Safra: $anoSafra');
}

// A2 
void a2() {
  var produtor = 'luanna fernandes'; // inferido: String
  var cidade = 'Ceres'; // inferido: String
  var areaHectares = 58.5; // inferido: double
  var anoSafra = 2026; // inferido: int

  print('--- A2 ---');
  print('Produtor: $produtor | Cidade: $cidade | Área: $areaHectares ha | '
      'Safra: $anoSafra');
}

// A3 
void a3() {
  const double alqueireGoiano = 4.84;
  final DateTime agora = DateTime.now();

  print('--- A3 ---');
  print('Alqueire goiano: $alqueireGoiano ha');
  print('Data/hora atual: $agora');

  // Ao trocar "final DateTime agora = DateTime.now();" por
  // "const DateTime agora = DateTime.now();" o DartPad acusa o erro:
  // "Const variables must be initialized with a constant value."
  // Isso acontece porque DateTime.now() só pode ser calculado em tempo de
  // execução (depende do relógio da máquina no momento em que o programa
  // roda), enquanto const exige um valor já conhecido em tempo de
  // compilação. final também cria uma variável que não pode ser
  // reatribuída, mas seu valor pode ser calculado em tempo de execução —
  // essa é a diferença: const é constante de compilação, final é
  // constante de execução (atribuída uma única vez, na primeira leitura).
}

// A4 
void a4() {
  const double alqueireGoiano = 4.84;
  double areaHectares = 58.5;
  double areaAlqueires = areaHectares / alqueireGoiano;

  print('--- A4 ---');
  print('${areaHectares.toStringAsFixed(2)} ha equivalem a '
      '${areaAlqueires.toStringAsFixed(2)} alqueires goianos');
}

// A5 
void a5() {
  double cotacao1 = 128.40;
  double cotacao2 = 132.90;
  double cotacao3 = 119.75;

  double maior = cotacao1 > cotacao2
      ? (cotacao1 > cotacao3 ? cotacao1 : cotacao3)
      : (cotacao2 > cotacao3 ? cotacao2 : cotacao3);

  double menor = cotacao1 < cotacao2
      ? (cotacao1 < cotacao3 ? cotacao1 : cotacao3)
      : (cotacao2 < cotacao3 ? cotacao2 : cotacao3);

  double media = (cotacao1 + cotacao2 + cotacao3) / 3;

  print('--- A5 ---');
  print('Maior: R\$ ${maior.toStringAsFixed(2)}');
  print('Menor: R\$ ${menor.toStringAsFixed(2)}');
  print('Média: R\$ ${media.toStringAsFixed(2)}');
}
