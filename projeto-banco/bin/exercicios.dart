//Exercícios de classes, classes abstratas, mixin, etc

/* void main() {
  Receita macarrao = Receita("Macarrão", 20.00);
  Receita lasanha = Receita ("Lasanha de queijo", 32.00);
  Receita burrata  = Receita ("Burrata ", 32.00);

  List <Receita> receitas = [macarrao, lasanha, burrata];

  for (Receita receita in receitas) {
    print(receita.nome);
    print(receita.preco);
  }
}

class Receita {
  String nome;
  double preco;

  Receita(this.nome, this.preco);
} 

import 'dart:io';

void main() {
    ItemEstoque smartphone = ItemEstoque("Smartphone", 100, 4800.00);
    ItemEstoque notebook = ItemEstoque("Notebook", 50, 4000.00);
    ItemEstoque monitor = ItemEstoque("Monitor", 50,749.00);
    ItemEstoque mouse = ItemEstoque("Mouse", 50, 350.00);
    ItemEstoque teclado = ItemEstoque("Teclado", 50, 250.00);

    List<ItemEstoque> itensEstoque = [smartphone, notebook, monitor, mouse, teclado];

    smartphone.registrarEntrada(20);
    notebook.registrarEntrada(20);
    monitor.atualizandoPreco(600.00);

    for (ItemEstoque produtos in itensEstoque) {
      print("Produto: ${produtos.nomeProduto}, Preço: R\$${produtos.preco}, Quantidade em estoque: ${produtos.quantidade}");
    }
}

class ItemEstoque {
    String nomeProduto;
    int quantidade;
    double preco;

    ItemEstoque(this.nomeProduto, this.quantidade, this.preco);

    void registrarEntrada(int valor) {
      quantidade+= valor;
    }

    void registrarSaida(int valor) {
      if (quantidade >= valor) {
        quantidade-= valor;
      } else {
        print('Não foi possível remover pois');
      }
    }

    void atualizandoPreco(double novoValor) {
      preco = novoValor;
    }
}


void main() {
  Cliente joaquim = Cliente('Joaquim', []);

  List<Cliente> quartos = [joaquim];

  joaquim.fazerReservas('101');
  joaquim.fazerReservas('102');
  joaquim.fazerReservas('103');
  
  joaquim.cancelarReserva('101');

}

class Cliente {
  String nomeCliente;
  List<String> _reservas;

  Cliente(this.nomeCliente, this._reservas);

  void fazerReservas(String quartos) {
    _reservas.add(quartos);
    _mostrarReserva();
  }

  void cancelarReserva(String quartos) {
    if(_reservas.contains(quartos)) {
      _reservas.remove(quartos);
      print("Reserva do quarto $quartos, cancelado com sucesso");
      _mostrarReserva();
    }
  }

  void _mostrarReserva () {
    print("A reserva do quarto está no nome de: $nomeCliente, quarto(s): $_reservas");
  }
}


class Funcionario {
  String nome;
  double salario;

  Funcionario(this.nome, this.salario);

  void trabalhar() {
    print("$nome trabalhou");
  }
}

class Cozinheiro extends Funcionario {
  Cozinheiro(super.nome, super.salario);

  @override
  void trabalhar() {
    print("Sou $nome, trabalho como cozinheiro e recebo $salario");
  }
}

class Garcom extends Funcionario {
  Garcom(super.nome, super.salario);

  @override
  void trabalhar() {
    print("Sou $nome, trabalho como garçom e recebo $salario");
  }
}

class Gerente extends Funcionario {
  Gerente(super.nome, super.salario);

  @override
  void trabalhar() {
    print("Sou $nome, trabalho como gerente e recebo $salario");
  }
}

void main() {
  Funcionario cozinheiro = Cozinheiro("Jean", 4000);

  cozinheiro.trabalhar();
}

abstract class Animal {

  String nome;

  Animal(this.nome);

  void emitirSom() {
    print("o animal fez algo");
  }
}

class Cachorro extends Animal {
  Cachorro(super.nome);

  @override
  void emitirSom() {
    print("O $nome late.");
  }

  void abanarRabo() {
     print("O $nome está abanando o rabo.");
  }
}

class Gato extends Animal {
  Gato(super.nome);

  @override
  void emitirSom() {
    print("O $nome miou.");
  }

  void arranhar() {
    print("O $nome está arranhando os móveis.");
  }
}

void main () {
  Cachorro cachorro = Cachorro("Cachorro");
  Gato gato = Gato("Gato");

  cachorro.emitirSom();
  cachorro.abanarRabo();
  gato.emitirSom();
  gato.arranhar();
}


abstract class Quartos {
  String tipoDeQuarto;
  double valorDiaria;
  int diarias;

  Quartos(this.diarias, this.valorDiaria,  this.tipoDeQuarto);

  void reservar() {
    print("Reserva realizada com sucesso, Tipo de quarto: $tipoDeQuarto, diarias: $diarias, valor: $valorDiaria");
  }

  void calcularValorTotal () {
    print("Total a pagar: R\$ ${valorDiaria * diarias}");
  }
} 

class QuartosSimples extends Quartos {
  QuartosSimples(int diarias) : super(diarias, 80.00, 'Simples');
} 

class QuartosMedio extends Quartos {
  QuartosMedio(int diarias) : super(diarias, 250.00, 'Médio');

  void cafeDaManha () {
    print("Servindo café da manhã no quarto do $tipoDeQuarto");
  }
} 

class QuartosLuxo extends Quartos {
  QuartosLuxo(int diarias) : super(diarias, 1000.00, 'Médio');

   void cafeDaManha () {
    print("Servindo café da manhã no quarto do $tipoDeQuarto");
  }

  void servicoDeQuarto () {
    print("Limpando o quarto $tipoDeQuarto");
  }
} 

void main() {
  QuartosSimples quartosSimples = QuartosSimples(8);
  quartosSimples.reservar();
  quartosSimples.calcularValorTotal();

  QuartosMedio quartosMedio = QuartosMedio(8);
  quartosMedio.reservar();
  quartosMedio.cafeDaManha();
  quartosMedio.calcularValorTotal();

  QuartosLuxo quartosLuxo = QuartosLuxo(8);
  quartosLuxo.reservar();
  quartosLuxo.cafeDaManha();
  quartosLuxo.servicoDeQuarto();
  quartosLuxo.calcularValorTotal();
}

abstract class Ingredientes {
  String nome;
  String tipo;

  Ingredientes(this.nome, this.tipo);

  void detalhes() {
    print("Ingrediente: $nome");
    print("Tipo: $tipo");
  }
}

class Frutas extends Ingredientes {

  Frutas(String nome) : super (nome, "Fruta");

  @override
  void detalhes() {
    print('Detalhes: "As frutas geralmente não são cozidas nas receitas."');
  }
}

class Legume extends Ingredientes {

  Legume(String nome) : super(nome, "Legumes");

  @override
  void detalhes() {
    print('Detalhes: "Os legumes geralmente precisam ser cozidos nas receitas."');
  }
}

class Tempero extends Ingredientes {

  Tempero(String nome) : super(nome, "Legumes");

  @override
  void detalhes() {
    print('Detalhes:"Os temperos são usados para condimentar os alimentos."');
  }
}

void main() {
  var banana = Frutas('Banana');
  var cenoura = Legume("Cenoura");
  var sal = Tempero("Sal");

  banana.detalhes();
  print('');
  cenoura.detalhes();
  print('');
  sal.detalhes();
}

abstract class Documento {
  String nomeDoDocumento;

  Documento(this.nomeDoDocumento);

  void imprimir();
}

class Relatorio extends Documento {
  Relatorio(super.nomeDoDocumento);

  @override
  void imprimir() {
    print('O $nomeDoDocumento foi enviado para impressão');
  }
}

void main() {
  Documento relatorio = Relatorio("Relatório Anual");
  relatorio.imprimir();
}
*/

/* abstract class Funcionarios {
  String nome;
  double salarioBase;

  Funcionarios(this.nome) : salarioBase = 3000.0;

  double calcularSalario();
}

class Analista extends Funcionarios {
  Analista(super.nome);
 
  @override
  double calcularSalario() {
    return salarioBase + (salarioBase * 1.2);
  }
}

class Gerente extends Funcionarios {
  Gerente(super.nome);

  @override
  double calcularSalario() {
    return salarioBase + (salarioBase * 1.5);
  }
}

class Diretor extends Funcionarios {
  Diretor(super.nome);

  @override
  double calcularSalario() {
    return salarioBase + (salarioBase * 2.0);
  }
}

void main() {
  Funcionarios joao = Analista("João");
  Funcionarios maria = Gerente("Maria");
  Funcionarios giovana = Diretor("Giovana");

  print("Salário do analista ${joao.nome} é de R\$${joao.calcularSalario()}");
  print("Salário do(a) gerente ${maria.nome} é de R\$${maria.calcularSalario()}");
  print("Salário do(a) diretor(a) ${giovana.nome} é de R\$${joao.calcularSalario()}");
} 

abstract class SerVivo {
  String nome;
  String tipo;

  SerVivo(this.nome, this.tipo);

  void mostrarCaracteristicas();
}

class Planta extends SerVivo{

  Planta(super.nome, super.tipo);
  
  @override
  void mostrarCaracteristicas() {
    print('$nome: é uma planta, não tem os cinco sentidos, é uma $tipo.');
}}

class Animal extends SerVivo{
  int tempoVida;

  Animal(super.nome, super.tipo, this.tempoVida);
  
  @override
  void mostrarCaracteristicas() {
    print('$nome: tem cinco sentidos, pensa e fala, é $tipo e vive em média $tempoVida anos.');
  }}
  
void main() {
  Planta girassol = Planta('Girassol', 'planta');
  Planta laranjeira = Planta('Laranjeira', 'planta');
  Animal humano = Animal("Ser humano", "bípede", 75);
  Animal cachorro = Animal ("Cachorro", "quadrupede", 20);
  Animal gato = Animal ("Gato", "quadrupede", 20);

  girassol.mostrarCaracteristicas();
  laranjeira.mostrarCaracteristicas();
  humano.mostrarCaracteristicas();
  cachorro.mostrarCaracteristicas();
  gato.mostrarCaracteristicas();
}


abstract class Agendamento {
  void calculaDuracaoConsulta();
  void verificaDisponibilidade();
}

abstract class NomeMedico {
  String nome;
  NomeMedico(this.nome);
}

class Medico extends NomeMedico implements Agendamento {

  Medico(super.nome);

  @override
  void calculaDuracaoConsulta() {
    print("Duração da consulta de $nome é de de 30 minutos");
  }

  @override
  void verificaDisponibilidade() {
    print("Verificar disponibilidade no calendário");
  }
}

class Dentista extends NomeMedico implements Agendamento {

  Dentista(super.nome);

  @override
  void calculaDuracaoConsulta() {
    print("Duração da consulta de $nome é de de 45 minutos");
  }

  @override
  void verificaDisponibilidade() {
   print("Verificar disponibilidade nos intervalos de 15 minutos");
  }
}


class GerenciadorDeAgendamento {
  List<Agendamento> profissionais = [];

  void adicionarProfissionais (Agendamento profissional) {
    profissionais.add(profissional);
  }

  void exibirDisponibilidade() {
    for (Agendamento profissional in profissionais) {
      profissional.calculaDuracaoConsulta();
      profissional.verificaDisponibilidade();
    }
  }
}

void main() {
  Medico medico = Medico("Médico");
  Dentista dentista = Dentista("Dentista");

  GerenciadorDeAgendamento gerenciador = GerenciadorDeAgendamento();
  gerenciador.adicionarProfissionais(medico);
  gerenciador.adicionarProfissionais(dentista);

  gerenciador.exibirDisponibilidade();
}
*/ 

mixin TaxaBagagem {
  double taxa = 0.10;

  double calcularTaxa(double valor) {
    return valor * taxa;
  }
}

abstract class Passagem {
  String cliente;
  double valorBase;

  Passagem(this.cliente, this.valorBase);

  double calcularPrecoFinal() {
    return valorBase;
  }
}

class PassagemComBagagem extends Passagem with TaxaBagagem {
  PassagemComBagagem(super.cliente, super.valorBase);

  @override
  double calcularPrecoFinal() {
    return valorBase + calcularTaxa(valorBase);
  }
}

class PassagemSemBagagem extends Passagem {
  PassagemSemBagagem(super.cliente, super.valorBase);
}


mixin ControleAcesso {
  bool verificarPermissaoAdmin(String papel) {
    return papel == 'admin';
  }

  void executarOperacao(String papel, Function operacao) {
    if(verificarPermissaoAdmin('admin')) {
      operacao();
    } else {
      print("Acesso negado");
    }
  }
}

class ServicoUsuario with ControleAcesso {
  void deletarUsuario() {
    executarOperacao('admin', () => print("Usuário deletado"));
  }
}

class ServicoProduto with ControleAcesso {
  void adicionarProduto() {
    executarOperacao('admin', () => print("Produto adicionado!"));
  }
}

//dart run bin/exercicios.dart