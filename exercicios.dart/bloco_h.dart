// Bloco H

void main() {
  h1();
  h2();
  h3();
  h4();
}

// H1
enum Atividade { plantio, adubacao, pulverizacao, colheita }

String descreverAtividade(Atividade atividade) {
  switch (atividade) {
    case Atividade.plantio:
      return 'Semeadura da cultura no talhão';
    case Atividade.adubacao:
      return 'Aplicação de fertilizantes no solo';
    case Atividade.pulverizacao:
      return 'Aplicação de defensivos agrícolas';
    case Atividade.colheita:
      return 'Retirada da produção do talhão';
  }
}

void h1() {
  print('--- H1 ---');
  for (Atividade atividade in Atividade.values) {
    print('$atividade -> ${descreverAtividade(atividade)}');
  }
}

// H2 
enum AtividadeCompleta {
  plantio(rotulo: 'Plantio', exigeRegistro: false),
  adubacao(rotulo: 'Adubação', exigeRegistro: false),
  pulverizacao(rotulo: 'Pulverização', exigeRegistro: true),
  colheita(rotulo: 'Colheita', exigeRegistro: false);

  final String rotulo;
  final bool exigeRegistro;

  const AtividadeCompleta({
    required this.rotulo,
    required this.exigeRegistro,
  });
}

void h2() {
  print('--- H2 ---');
  for (AtividadeCompleta atividade in AtividadeCompleta.values) {
    print('${atividade.rotulo} — exige registro de defensivo? '
        '${atividade.exigeRegistro}');
  }
}

// H3
void validarArea(double area) {
  if (area <= 0) {
    throw ArgumentError('A área deve ser maior que zero');
  }
}

void h3() {
  print('--- H3 ---');
  try {
    validarArea(-10);
  } catch (erro) {
    print('Erro capturado: $erro');
  }
}

// H4
void h4() {
  print('--- H4 ---');
  for (double area in [-5.0, 30.0]) {
    try {
      validarArea(area);
      print('Área $area válida');
    } catch (erro) {
      print('Erro capturado: $erro');
    } finally {
      print('Validação da área $area finalizada.');
    }
  }
  // O bloco finally executa tanto quando a validação falha (área -5.0,
  // que lança o erro) quanto quando ela é bem-sucedida (área 30.0),
  // confirmando por experimento que finally roda independentemente do
  // resultado.
}
