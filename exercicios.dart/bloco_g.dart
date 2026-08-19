// Bloco G 

void main() {
  g1();
  g2();
  g3();
  g4();
  g5();
  g6();
  g7();
}

// G1/G2 
class Produtor {
  final String nome;
  final String cidade;
  final String? telefone;

  Produtor({
    required this.nome,
    required this.cidade,
    this.telefone,
  });

  Produtor.semTelefone({
    required this.nome,
    required this.cidade,
  }) : telefone = null;
}

void g1() {
  Produtor produtor = Produtor(
    nome: 'Sebastião Ribeiro',
    cidade: 'Ceres',
    telefone: '(62) 99999-0000',
  );

  print('--- G1 ---');
  print('${produtor.nome} — ${produtor.cidade} — ${produtor.telefone}');
}

void g2() {
  Produtor produtorSemTelefone = Produtor.semTelefone(
    nome: 'Maria das Dores',
    cidade: 'Rialma',
  );

  print('--- G2 ---');
  print('${produtorSemTelefone.nome} — ${produtorSemTelefone.cidade} — '
      '${produtorSemTelefone.telefone ?? "sem telefone"}');
}

// G3/G4/G5 
class Talhao {
  final String nome;
  final double area;
  final String cultura;

  static const double alqueireGoiano = 4.84;

  Talhao({
    required this.nome,
    required this.area,
    required this.cultura,
  });

  double get areaEmAlqueires => area / alqueireGoiano;

  bool get areaPequena => area < 20;

  @override
  String toString() {
    return 'Talhão $nome: ${area.toStringAsFixed(1)} ha de $cultura '
        '(${areaEmAlqueires.toStringAsFixed(2)} alqueires)';
  }
}

void g3() {
  Talhao talhao = Talhao(nome: '1', area: 45.0, cultura: 'soja');

  print('--- G3 ---');
  print('Área em alqueires: ${talhao.areaEmAlqueires.toStringAsFixed(2)}');
  print('Área pequena (< 20 ha)? ${talhao.areaPequena}');
}

void g4() {
  Talhao talhao = Talhao(nome: '2', area: 15.0, cultura: 'milho');

  print('--- G4 ---');
  print(talhao); // usa o toString sobrescrito
}

void g5() {
  print('--- G5 ---');
  // Acessando a constante static sem criar nenhum objeto Talhao
  print('Alqueire goiano: ${Talhao.alqueireGoiano} ha');
}

// G6
void g6() {
  List<Talhao> talhoes = [
    Talhao(nome: '1', area: 45.0, cultura: 'soja'),
    Talhao(nome: '2', area: 15.0, cultura: 'milho'),
    Talhao(nome: '3', area: 80.0, cultura: 'soja'),
  ];

  double areaTotal = talhoes.fold(0.0, (soma, t) => soma + t.area);
  List<Talhao> talhoesSoja =
      talhoes.where((t) => t.cultura == 'soja').toList();
  Talhao maiorTalhao = talhoes.reduce((a, b) => a.area > b.area ? a : b);

  print('--- G6 ---');
  print('Área total: ${areaTotal.toStringAsFixed(1)} ha');
  print('Talhões de soja: $talhoesSoja');
  print('Maior talhão: $maiorTalhao');
  // Comparado com a versão que usava Map (Bloco E), a versão com objetos
  // Talhao mantém dados e comportamento juntos: a área em alqueires e o
  // texto de exibição já vêm prontos do próprio objeto, sem precisar
  // recalcular tudo manualmente a cada consulta.
}

// G7 
abstract class Cultura {
  final String nome;
  final int cicloDias;

  Cultura({required this.nome, required this.cicloDias});

  String resumo() => '$nome: ciclo de $cicloDias dias';
}

class Soja extends Cultura {
  Soja() : super(nome: 'Soja', cicloDias: 120);
}

class Milho extends Cultura {
  Milho() : super(nome: 'Milho', cicloDias: 150);
}

void g7() {
  List<Cultura> culturas = [Soja(), Milho()];

  print('--- G7 ---');
  for (Cultura cultura in culturas) {
    print(cultura.resumo());
  }
}
