import 'dart:io';

void main(){
    print("\n\t\t\t\t\t\t\t================================================================================================");
    print("\t\t\t\t\t\t\t\tSejam bem-vindos a loja Cuidapet! Em breve teremos um sistema de autoatendimento.");

    print("\n\t\t\t\t\t\t\t\tEsse petShop está localizado no centro da cidade na Rua Ferreira de Assis 802");
    print("\t\t\t\t\t\t\t\t\t\t\t  Telefone: (00) 12345-6789");

    print("\n\t\t\t\t\t\t\t================================================================================================");

    print("\n\t\t\t\t\t\t\t\t\t\t\t   Informe seu nome: ");
    String nome = stdin.readLineSync()!;
    print("\n\t\t\t\t\t\t\t================================================================================================");

    print("\t\t\t\t\t\t\t Prezado(a), $nome Seja muito bem-vindo(a) à nossa loja.");

    print("\n\t\t\t\t\t Oferecemos em nossa loja produtos e serviços para seu PET. Para venda de produtos, procure o colaborador Junior e, \n\t\t\t\t\tpara serviços como banho e tosa, procure o colaborador Neto. Obrigado e esperamos que tenha uma ótima experiência em nossa loja.");

    print("\n\t\t\t\t\t\t\t================================================================================================");


    while(true){

    print("\n\t\t\t\t\t\t\t\t\t\t MENU DE OFERTAS: ");
    
      print('\t\t\t\t\t\t\t\t\t\t\t 1 - Ver ofertas de Produtos');
      print('\t\t\t\t\t\t\t\t\t\t\t 2 - Ver ofertas de Servicos');
      print('\t\t\t\t\t\t\t\t\t\t\t 3 - Ver ofertas de Roupas');  
      print('\t\t\t\t\t\t\t\t\t\t\t 4 - Ver novos servicos');
      print('\t\t\t\t\t\t\t\t\t\t\t 5 - Promocao I - 10% de desconto');
      print('\t\t\t\t\t\t\t\t\t\t\t 6 - Promocao II - 20% de desconto');

      print('');
     
      stdout.write('\n\t\t\t\t\t\t\t\t\t\t\t Escolha uma opcão: ');
      
      int opcao = int.parse(stdin.readLineSync()!);

      print('');

      print("\n\t\t\t\t\t\t\t================================================================================================");


    

    switch (opcao) {
      case 1:
        print("OFERTAS DE PRODUTOS: ");
        print("Ração Royal Canin Indor 7,5kg com o valor promocional de R\$ 280,00");
      break;

      case 2:
        print('Banho e Tosa na promocao');print('Pelo preco do banho: R\$ 54,00');
      break;

      case 3:  
        print('Roupas em oferta - Capa de Chuva R\$ 59,99');
      break;

      case 4:
        print('Novos servicos oferecidos:'); 
        print('Hidratacao de Pelo: R\$ 39,99');
        print('Tosa Higienica: R\$ 10,99');
        print('Tingimento dos Pelos: R\$ 55,99');
      break;

      case 5:
        print('Promocao I - 10% de desconto'); print('Compre um saco de racao 15kg por R\$ 345,99');
        print('e ganhe 10% de desconto no banho!');
          double precoBanho = 54.00;
          double desconto = precoBanho * 0.10;
          double banhoFinal = precoBanho - desconto;
        print('Banho normal: R\$ ${precoBanho.toStringAsFixed(2)}');
        print('Desconto 10%: R\$ ${desconto.toStringAsFixed(2)}');
        print('Banho com desconto: R\$ ${banhoFinal.toStringAsFixed(2)}'); 
      break;

      case 6:
        print('Promocao II - 20% de desconto');
        print('Compre 1 Banho + Tosa Higienica + Hidratacao');
        print('e ganhe 20% de desconto no total!');
          double banho = 54.00;
          double tosa = 10.99;
          double hidratacao = 39.99;
          double total = banho + tosa + hidratacao;
          double desconto20 = total * 0.20;
          double totalFinal = total - desconto20;
        print('Banho: R\$ ${banho.toStringAsFixed(2)}');
        print('Tosa: R\$ ${tosa.toStringAsFixed(2)}');
        print('Hidratacao: R\$ ${hidratacao.toStringAsFixed(2)}');
        print('Subtotal: R\$ ${total.toStringAsFixed(2)}');
        print('Desconto 20%: R\$ ${desconto20.toStringAsFixed(2)}');
        print('Total final: R\$ ${totalFinal.toStringAsFixed(2)}');
      break;

      default:
        print('Opcao invalida! Digite um numero de 1 a 6.'); 
        print("\n\t\t\t\t\t\t\t================================================================================================");

    }
    } 
}

