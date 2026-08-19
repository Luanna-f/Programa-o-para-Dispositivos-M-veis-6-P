// Bloco I 

Future<void> main() async {
  await i1();
  i2();
  await i3();
}


Future<double> lerUmidadeSolo() async {
  await Future.delayed(Duration(seconds: 2));
  return 38.5;
}

// I1 
Future<void> i1() async {
  print('--- I1 ---');
  print('Lendo sensor de umidade...');
  double umidade = await lerUmidadeSolo();
  print('Leitura concluída: $umidade%');
}

// I2 
void i2() {
  print('--- I2 ---');
  var resultado = lerUmidadeSolo();
  print('Valor devolvido sem await: $resultado');
  // Sem await, a função devolve imediatamente um objeto Future<double>
  // ainda pendente (algo como "Instance of 'Future<double>'"), e não o
  // valor 38.5. O valor real só fica disponível quando o Future é
  // concluído (após os 2 segundos), e só pode ser obtido com await ou
  // com .then().
}

// I3 
Future<void> i3() async {
  print('--- I3 ---');

  Stopwatch cronometroSequencial = Stopwatch()..start();
  await lerUmidadeSolo();
  await lerUmidadeSolo();
  await lerUmidadeSolo();
  cronometroSequencial.stop();
  print('Tempo sequencial: ${cronometroSequencial.elapsedMilliseconds} ms');

  Stopwatch cronometroSimultaneo = Stopwatch()..start();
  await Future.wait([
    lerUmidadeSolo(),
    lerUmidadeSolo(),
    lerUmidadeSolo(),
  ]);
  cronometroSimultaneo.stop();
  print('Tempo simultâneo: ${cronometroSimultaneo.elapsedMilliseconds} ms');

  // As três leituras sequenciais  aproximadamente 6 segundos, pois
  // cada await espera a leitura anterior terminar antes de iniciar a
  // próxima. Com Future.wait, as três leituras começam ao mesmo tempo e o
  // tempo total fica próximo de apenas 2 segundos — o tempo da leitura
  // mais lenta, e não a soma de todas.
}
