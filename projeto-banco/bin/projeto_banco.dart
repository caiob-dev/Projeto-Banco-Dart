import 'package:projeto_banco/conta.dart';

void main() {
  ContaCorrente contaManuella = ContaCorrente("Manuella", 3000);
  ContaPoupanca contaClaudia= ContaPoupanca("Claudia", 4000);
  ContaSalario contaCaio = ContaSalario("Caio", 1000, "Google", "99.015.273/0001-77");
  ContaEmpresa contaAvanildo = ContaEmpresa("Avanildo", 2000);
  ContaInvestimento contaNathalia = ContaInvestimento("Nathalia", 5000);

  contaManuella.mostrarSaldo();
  contaManuella.receberDinheiro(200);
  contaManuella.enviarDinheiro(3300);

  contaClaudia.mostrarSaldo();
  contaClaudia.enviarDinheiro(4300);
  contaClaudia.calcularRendimento();
  contaClaudia.mostrarSaldo();

  contaCaio.mostrarSaldo();
  contaCaio.receberSalario(2000);
  contaCaio.mostrarSaldo();
  
  contaAvanildo.enviarDinheiro(1000);

  contaNathalia.receberDinheiro(1000);
}  

