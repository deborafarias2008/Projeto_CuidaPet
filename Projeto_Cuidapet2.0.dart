import 'dart:io';

const String CODIGO_RESTRITO = "cuidapetrestrito";
const int LIMITE_CARRINHO = 3;
const double DESCONTO_DINHEIRO = 0.10;

final Map<int, Map<String, dynamic>> produtos = {
  101: {"nome": "Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg", "preco": 290.00},
  102: {"nome": "Ração Royal Canin Sterilised para Gatos Adultos Castrados", "preco": 492.00},
  103: {"nome": "Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais", "preco": 23.92},
  104: {"nome": "Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades", "preco": 38.61},
};

final Map<int, Map<String, dynamic>> servicos = {
  201: {"nome": "Banho e tosa", "preco": 55.99},
  202: {"nome": "Tosa higiênica", "preco": 12.99},
  203: {"nome": "Hidratação dos pelos", "preco": 20.99},
};

List<double> vendasDia = [];

//   FUNÇÕES UTILITÁRIAS

void linha() {
  print("-" * 50);
}

int lerInteiro(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? entrada = stdin.readLineSync();
    int? valor = int.tryParse(entrada ?? "");
    if (valor != null) return valor;
    print("⚠ Entrada inválida. Digite um número.");
  }
}

double lerDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? entrada = stdin.readLineSync();
    double? valor = double.tryParse(entrada ?? "");
    if (valor != null) return valor;
    print("⚠ Valor inválido. Digite um número.");
  }
}

String lerOpcaoPagamento() {
  while (true) {
    stdout.write("  Forma de pagamento (D - Dinheiro / C - Cartão): ");
    String forma = (stdin.readLineSync() ?? "").trim().toUpperCase();
    if (forma == "D" || forma == "C") return forma;
    print("  ⚠ Opção inválida. Digite D ou C.");
  }
}

List<double> aplicarDesconto(double total, String forma) {
  if (forma == "D") {
    double desconto = total * DESCONTO_DINHEIRO;
    return [total - desconto, desconto];
  }
  return [total, 0.0];
}

bool carrinhocheio(List carrinho) {
  return carrinho.length >= LIMITE_CARRINHO;
}

//   FUNÇÕES DE EXIBIÇÃO

void exibirBoasVindas(String nome) {
  linha();
  print("  Bem vindo ao autoatendimento do Cuidapet");
  linha();
  print("  Olá, $nome!");
}

void exibirMenuPrincipal() {
  print("\n  MENU PRINCIPAL");
  linha();
  print("  1 - Ver promoções");
  print("  2 - Solicitar serviço");
  print("  3 - Listar carrinho de compra");
  print("  4 - Finalizar carrinho de compra");
  print("  0 - Sair");
  linha();
}

void exibirPromocoes() {
  print("\n  PROMOÇÕES DISPONÍVEIS");
  linha();
  produtos.forEach((codigo, item) {
    print("  Código $codigo - ${item['nome']}");
    print("           Preço: R\$ ${item['preco'].toStringAsFixed(2)}");
  });
  linha();
  print("  8 - Adicionar ao carrinho de compras");
  print("  0 - Voltar");
  linha();
}

void exibirServicos() {
  print("\n  SERVIÇOS DISPONÍVEIS");
  linha();
  servicos.forEach((codigo, item) {
    print("  Código $codigo - ${item['nome']} - R\$ ${item['preco'].toStringAsFixed(2)}");
  });
  linha();
  print("  8 - Adicionar ao carrinho de compras");
  print("  0 - Voltar");
  linha();
}

void exibirCarrinho(List<Map<String, dynamic>> carrinho) {
  print("\n  SEU CARRINHO");
  linha();
  if (carrinho.isEmpty) {
    print("  Carrinho vazio.");
  } else {
    double total = 0;
    for (int i = 0; i < carrinho.length; i++) {
      print("  ${i + 1}. ${carrinho[i]['nome']}");
      print("     R\$ ${carrinho[i]['preco'].toStringAsFixed(2)}");
      total += carrinho[i]['preco'];
    }
    linha();
    print("  Total parcial: R\$ ${total.toStringAsFixed(2)}");
  }
  linha();
}

//   FUNÇÕES DE ADIÇÃO AO CARRINHO

void adicionarAoCarrinho(
    List<Map<String, dynamic>> carrinho, Map<int, Map<String, dynamic>> catalogo) {
  if (carrinhocheio(carrinho)) {
    print("\n  Seu carrinho já está cheio. Acesso restrito.");
    return;
  }

  int codigo = lerInteiro("  Digite o código do item: ");
  if (catalogo.containsKey(codigo)) {
    carrinho.add({
      "nome": catalogo[codigo]!["nome"],
      "preco": catalogo[codigo]!["preco"],
    });
    print("  '${catalogo[codigo]!['nome']}' adicionado ao carrinho!");
    print("  Itens no carrinho: ${carrinho.length}/$LIMITE_CARRINHO");
  } else {
    print("  ⚠ Código inválido.");
  }
}

//   FUNÇÕES DE SUBMENU

void menuPromocoes(List<Map<String, dynamic>> carrinho) {
  while (true) {
    exibirPromocoes();
    int opcao = lerInteiro("  Digite sua opção desejada: ");
    if (opcao == 8) {
      adicionarAoCarrinho(carrinho, produtos);
    } else if (opcao == 0) {
      break;
    } else {
      print("  ⚠ Opção inválida.");
    }
  }
}

void menuServicos(List<Map<String, dynamic>> carrinho) {
  while (true) {
    exibirServicos();
    int opcao = lerInteiro("  Digite sua opção desejada: ");
    if (opcao == 8) {
      adicionarAoCarrinho(carrinho, servicos);
    } else if (opcao == 0) {
      break;
    } else {
      print("  ⚠ Opção inválida.");
    }
  }
}

//   FINALIZAR COMPRA (AUTOATENDIMENTO)

void finalizarCompra(List<Map<String, dynamic>> carrinho, String nomeCliente) {
  if (carrinho.isEmpty) {
    print("\n  ⚠ Carrinho vazio. Adicione itens antes de finalizar.");
    return;
  }

  exibirCarrinho(carrinho);
  String forma = lerOpcaoPagamento();
  double totalBruto = carrinho.fold(0.0, (soma, item) => soma + item['preco']);
  List<double> resultado = aplicarDesconto(totalBruto, forma);
  double totalFinal = resultado[0];
  double desconto = resultado[1];

  linha();
  if (desconto > 0) {
    print("  Desconto (10% dinheiro): - R\$ ${desconto.toStringAsFixed(2)}");
  }
  print("  TOTAL FINAL: R\$ ${totalFinal.toStringAsFixed(2)}");
  linha();
  print("  Compra finalizada! Obrigado, $nomeCliente!");

  vendasDia.add(totalFinal);
  carrinho.clear();
}

//   ÁREA RESTRITA (FUNCIONÁRIOS)

void areaRestrita() {
  print("\n  ÁREA RESTRITA - FUNCIONÁRIOS");
  linha();
  stdout.write("  Nome do cliente atendido: ");
  String nomeCliente = stdin.readLineSync()?.trim() ?? "";

  double total = lerDouble("  Valor gasto por $nomeCliente (R\$): ");
  String forma = lerOpcaoPagamento();
  List<double> resultado = aplicarDesconto(total, forma);
  double totalFinal = resultado[0];
  double desconto = resultado[1];

  linha();
  if (desconto > 0) {
    print("  Desconto (10% dinheiro): - R\$ ${desconto.toStringAsFixed(2)}");
  }
  print("  VALOR FINAL: R\$ ${totalFinal.toStringAsFixed(2)}");
  linha();

  vendasDia.add(totalFinal);
  print("  Venda registrada com sucesso!");
}

//   MENU PRINCIPAL (AUTOATENDIMENTO)

void menuAutoatendimento(String nomeCliente) {
  List<Map<String, dynamic>> carrinho = [];
  exibirBoasVindas(nomeCliente);

  while (true) {
    exibirMenuPrincipal();
    int opcao = lerInteiro("  Digite sua opção desejada: ");

    if (opcao == 1) {
      menuPromocoes(carrinho);
    } else if (opcao == 2) {
      menuServicos(carrinho);
    } else if (opcao == 3) {
      exibirCarrinho(carrinho);
    } else if (opcao == 4) {
      finalizarCompra(carrinho, nomeCliente);
    } else if (opcao == 0) {
      print("\n  Até logo, $nomeCliente! 🐾");
      break;
    } else {
      print("  ⚠ Opção inválida.");
    }
  }
}

//   RELATÓRIO DIÁRIO

void exibirRelatorioDiario() {
  linha();
  print("  RELATÓRIO DO DIA");
  linha();
  print("  Total de vendas realizadas : ${vendasDia.length}");
  double totalGeral = vendasDia.fold(0.0, (soma, v) => soma + v);
  print("  Valor total arrecadado     : R\$ ${totalGeral.toStringAsFixed(2)}");
  linha();
}

//   PONTO DE ENTRADA

void main() {
  print("\n" + "=" * 50);
  print("       CUIDAPET 2.0 - AUTOATENDIMENTO");
  print("=" * 50);

  while (true) {
    stdout.write("\n  Por favor, digite seu nome: ");
    String nome = stdin.readLineSync()?.trim() ?? "";

    if (nome.isEmpty) {
      print("  ⚠ Nome não pode ser vazio.");
      continue;
    }

    if (nome.toLowerCase() == CODIGO_RESTRITO) {
      areaRestrita();
    } else {
      menuAutoatendimento(nome);
    }

    stdout.write("\n  Novo atendimento? (S/N): ");
    String continuar = (stdin.readLineSync() ?? "").trim().toUpperCase();
    if (continuar != "S") break;
  }

  exibirRelatorioDiario();
  print("  Sistema encerrado. Até logo!🐾\n");
}