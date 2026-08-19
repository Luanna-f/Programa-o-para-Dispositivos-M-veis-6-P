// Bloco J 

Future<void> main() async {
  j1();
  j2();
  await j3();
}

class Talhao {
  final String nome;
  final double area;
  final String cultura;

  static const double alqueireGoiano = 4.84;

  Talhao({required this.nome, required this.area, required this.cultura});

  double get areaEmAlqueires => area / alqueireGoiano;
}

List<Talhao> talhoesDaPropriedade() {
  return [
    Talhao(nome: '1', area: 45.0, cultura: 'soja'),
    Talhao(nome: '2', area: 15.0, cultura: 'milho'),
    Talhao(nome: '3', area: 80.0, cultura: 'soja'),
    Talhao(nome: '4', area: 20.0, cultura: 'sorgo'),
  ];
}

String _formatarBr(double numero) {
  return numero.toStringAsFixed(2).replaceAll('.', ',');
}

// J1 
void j1() {
  List<Talhao> talhoes = talhoesDaPropriedade();
  double areaTotal = talhoes.fold(0.0, (soma, t) => soma + t.area);

  Map<String, double> areaPorCultura = {};
  for (Talhao t in talhoes) {
    areaPorCultura[t.cultura] = (areaPorCultura[t.cultura] ?? 0) + t.area;
  }

  Talhao maiorTalhao = talhoes.reduce((a, b) => a.area > b.area ? a : b);

  print('--- J1 ---');
  print('Relatório da propriedade');
  print('Área total: ${_formatarBr(areaTotal)} ha');
  for (var entrada in areaPorCultura.entries) {
    double percentual = (entrada.value / areaTotal) * 100;
    print('  ${entrada.key}: ${_formatarBr(entrada.value)} ha '
        '(${_formatarBr(percentual)}%)');
  }
  print('Maior talhão: ${maiorTalhao.nome} com '
      '${_formatarBr(maiorTalhao.area)} ha');
}

// J2
enum AtividadeAgricola { plantio, adubacao, pulverizacao, colheita }

class Registro {
  final String talhao;
  final AtividadeAgricola atividade;
  final DateTime data;
  final String? observacao;

  Registro({
    required this.talhao,
    required this.atividade,
    required this.data,
    this.observacao,
  }) {
    if (data.isAfter(DateTime.now())) {
      throw ArgumentError('A data do registro não pode ser no futuro');
    }
  }

  @override
  String toString() {
    String obs = observacao != null ? ' — $observacao' : '';
    return '${atividade.name} em ${data.day}/${data.month}/${data.year}$obs';
  }
}

void j2() {
  print('--- J2 ---');

  List<Registro> registros = [];
  try {
    registros.add(Registro(
      talhao: '1',
      atividade: AtividadeAgricola.plantio,
      data: DateTime(2026, 3, 5),
      observacao: 'Solo em boas condições',
    ));
    registros.add(Registro(
      talhao: '1',
      atividade: AtividadeAgricola.adubacao,
      data: DateTime(2026, 3, 20),
    ));
    registros.add(Registro(
      talhao: '3',
      atividade: AtividadeAgricola.plantio,
      data: DateTime(2026, 3, 8),
    ));
  } catch (erro) {
    print('Erro ao criar registro: $erro');
  }

  Map<String, List<Registro>> historicoPorTalhao = {};
  for (Registro r in registros) {
    historicoPorTalhao.putIfAbsent(r.talhao, () => []).add(r);
  }

  for (var entrada in historicoPorTalhao.entries) {
    print('Talhão ${entrada.key}:');
    for (Registro r in entrada.value) {
      print('  - $r');
    }
  }
}

// J3 
Future<double?> consultarCotacao(String cultura) async {
  await Future.delayed(Duration(milliseconds: 500));

  Map<String, double> cotacoesDisponiveis = {
    'soja': 128.40,
    'milho': 62.10,
  };

  return cotacoesDisponiveis[cultura]; // null se a cultura não tiver cotação
}

Future<void> j3() async {
  print('--- J3 ---');

  List<Talhao> talhoes = talhoesDaPropriedade();
  const double produtividadeMedia = 60.0; // sc/ha, valor de referência

  double receitaTotal = 0;

  for (Talhao talhao in talhoes) {
    double? cotacao = await consultarCotacao(talhao.cultura);

    if (cotacao == null) {
      print('Talhão ${talhao.nome} (${talhao.cultura}): '
          'cotação indisponível, receita não estimada');
      continue;
    }

    double receitaTalhao = talhao.area * produtividadeMedia * cotacao;
    receitaTotal += receitaTalhao;
    print('Talhão ${talhao.nome} (${talhao.cultura}): '
        'R\$ ${_formatarBr(receitaTalhao)}');
  }

  print('Receita total estimada da propriedade: R\$ '
      '${_formatarBr(receitaTotal)}');
}
