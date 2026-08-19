// Bloco D 

void main() {
  d1();
  d2();
  d3();
  d4();
  d5();
  d6();
}

// D1
void d1() {
  double produtividade = 63.0;
  String faixa;

  if (produtividade < 50) {
    faixa = 'baixa';
  } else if (produtividade <= 70) {
    faixa = 'média';
  } else {
    faixa = 'alta';
  }

  print('--- D1 ---');
  print('Produtividade $produtividade sc/ha -> faixa $faixa');
}

// D2 
String classificarProdutividade(double produtividade) {
  return switch (produtividade) {
    < 50 => 'baixa',
    <= 70 => 'média',
    _ => 'alta',
  };
}

void d2() {
  print('--- D2 ---');
  print('45.0 -> ${classificarProdutividade(45.0)}');
  print('63.0 -> ${classificarProdutividade(63.0)}');
  print('82.0 -> ${classificarProdutividade(82.0)}');
}

// D3 
void d3() {
  const double alqueireGoiano = 4.84;

  print('--- D3 ---');
  for (int hectares = 10; hectares <= 100; hectares += 10) {
    double alqueires = hectares / alqueireGoiano;
    print('$hectares ha = ${alqueires.toStringAsFixed(2)} alqueires');
  }
}

// D4 
void d4() {
  int estoque = 5000;
  int retiradaDiaria = 350;
  int dias = 0;

  while (estoque > 0) {
    estoque -= retiradaDiaria;
    dias++;
  }

  print('--- D4 ---');
  print('O estoque acaba em $dias dias');
}

// D5
void d5() {
  List<String> mesesSafra = ['outubro', 'novembro', 'dezembro', 'janeiro'];

  print('--- D5 ---');
  int numero = 1;
  for (String mes in mesesSafra) {
    print('$numero. $mes');
    numero++;
  }
}

// D6 
void d6() {
  List<double> areas = [45.0, -5.0, 80.0, 0.0, 60.0, 30.0, 20.0];
  double soma = 0;

  print('--- D6 ---');
  for (double area in areas) {
    if (area <= 0) continue;
    soma += area;
    if (soma > 200) {
      print('Soma passou de 200 ha, interrompendo laço.');
      break;
    }
  }
  print('Soma final: ${soma.toStringAsFixed(1)} ha');
}
