abstract class Conta {
  String titular;
  double _saldo;

  Conta(this.titular, this._saldo);

  void receberDinheiro(double valor) {
    _saldo += valor;
    mostrarSaldo();
  }

  void enviarDinheiro(double valor) {
    _saldo -= valor;
    mostrarSaldo();
  }

  void mostrarSaldo() {
    print("O saldo atual de $titular, é: R\$ $_saldo reais");
  }
}

class ContaCorrente extends Conta {
  double emprestimo = 300;

  ContaCorrente(super.titular, super._saldo);

  @override // sobrescrevendo a função de enviarDinheiro()
  void enviarDinheiro(double valor) {
    if (_saldo + emprestimo >= valor) {
      _saldo -= valor;
      mostrarSaldo();
    }
  }
}

class ContaPoupanca extends Conta {
  double rendimento = 0.05;

  ContaPoupanca(super.titular, super._saldo);

  void calcularRendimento() {
     _saldo += _saldo * rendimento;
  }

  @override
  
  void enviarDinheiro(double valor) {
    if (valor <= _saldo) {
      _saldo -= valor;
      mostrarSaldo();
    } else {
      print("Você não pode realizar tal ação, pois o seu saldo é menor que valor inserido e sua conta é do tipo poupança.");
    }
  }
}

class ContaSalario extends Conta  {

  String empresa;
  String cnpjEmpresa; 

  ContaSalario(super.titular, super._saldo ,this.empresa, this.cnpjEmpresa);

  void receberSalario(double valor) {
    _saldo += valor;
    print("O salário da $empresa, de CNPJ $cnpjEmpresa, no valor de R\$ $valor, foi depositado!");
  }
}

mixin Imposto {
  double imposto = 0.03;

  double valorTaxado(double valor) {
    return valor * imposto;
  }
}

class ContaEmpresa extends Conta with Imposto {
  ContaEmpresa(super.titular, super._saldo);

  @override 
  void receberDinheiro(double valor) {
    _saldo += valor - valorTaxado(valor);
    mostrarSaldo();
  }

  @override
  void enviarDinheiro(double valor) {
    if(_saldo >= valor + valorTaxado(valor)) {
      _saldo -= valor + valorTaxado(valor);
      mostrarSaldo();
    }
  }
}

class ContaInvestimento extends Conta with Imposto {
  ContaInvestimento(super.titular, super._saldo);

  @override
  void receberDinheiro(double valor) {
    _saldo += valor - valorTaxado(valor);
    mostrarSaldo();
  }

  @override
  void enviarDinheiro(double valor) {
    if(_saldo >= valor + valorTaxado(valor)){
      _saldo -= valor + valorTaxado(valor);
      mostrarSaldo();
    }
  }
}