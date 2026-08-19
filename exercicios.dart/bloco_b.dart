// Bloco B 

void main() {
  b1();
  b2();
  b3();
  b4();
  b5();
}

// B1 
void b1() {
  String? telefone;

  print('--- B1 ---');
  print('Telefone: ${telefone ?? "não informado"}');
}

// B2 
void b2() {
  String? telefone;

  // print(telefone.length); // Erro do analisador do Dart:
  // "The property 'length' can't be unconditionally accessed because the
  // receiver can be 'null'. Try making the access conditional (using '?.')
  // or adding a null check to the type."

  print('--- B2 ---');
  print('Tamanho do telefone: ${telefone?.length}'); // corrigido com ?.
}

// B3 
String classificarChuva(double? chuvaMm) {
  if (chuvaMm == null) return 'sem registro';
  if (chuvaMm < 20) return 'seca';
  return 'normal';
}

void b3() {
  print('--- B3 ---');
  print('null -> ${classificarChuva(null)}');
  print('12.0 -> ${classificarChuva(12.0)}');
  print('45.0 -> ${classificarChuva(45.0)}');
}

// B4 
double? sacasPorHectare(double sacas, double areaHectares) {
  if (areaHectares <= 0) return null;
  return sacas / areaHectares;
}

void b4() {
  print('--- B4 ---');

  double? resultado = sacasPorHectare(3500, 50);
  if (resultado != null) {
    print('Produtividade: ${resultado.toStringAsFixed(2)} sc/ha');
  } else {
    print('Área inválida para cálculo de produtividade');
  }

  double? resultadoInvalido = sacasPorHectare(3500, 0);
  if (resultadoInvalido != null) {
    print('Produtividade: ${resultadoInvalido.toStringAsFixed(2)} sc/ha');
  } else {
    print('Área inválida para cálculo de produtividade');
  }
}

// B5 
void b5() {
  print('--- B5 ---');

  String? telefone;
  // print(telefone!.length);
  // Mensagem em tempo de execução:
  // "Unhandled exception: Null check operator used on a null value"
  //
  // O operador ! promete ao compilador que o valor não é nulo, mas essa
  // promessa não é verificada durante a compilação. Se a promessa for
  // falsa, o programa quebra apenas em tempo de execução (runtime), muitas
  // vezes já em produção. Por isso ele deve ser evitado: é preferível usar
  // verificações explícitas (if, ?., ??) que tratam o caso nulo sem
  // derrubar o aplicativo.

  print('Linha acima mantida comentada para o programa não quebrar.');
}
