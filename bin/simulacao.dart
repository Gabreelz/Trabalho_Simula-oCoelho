void main() {
  int jovens = 2;
  int adultos = 0;
  int mesAtual = 1;

  print("\n\n=== SIMULAÇÃO DE COELHOS ===");
  print("");
  print("=== Simulação A ===");
  while (mesAtual <= 12) {
    adultos += jovens;

    jovens = adultos;

    int total = jovens + adultos;

    print("Fim do Mês $mesAtual: População de coelhos: $total, Jovens: $jovens, Adultos: $adultos");

    mesAtual++;
  }

  print("");
  print("=== Simulação B ===");

  mesAtual = 13;
  while (mesAtual <= 24) {
    adultos += jovens;
    jovens = adultos;
    int total = jovens + adultos;

    total = (total * 0.25).toInt();

    double proporcaoJovens = jovens / (jovens + adultos);
    double proporcaoAdultos = adultos / (jovens + adultos);

    jovens = (total * proporcaoJovens).toInt();
    adultos = (total * proporcaoAdultos).toInt();

    print("Fim do Mês $mesAtual (com predador): População de coelhos: $total, Jovens: $jovens, Adultos: $adultos");

    mesAtual++;
  }
}