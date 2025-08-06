
import'dart:io';


class Contabancaria {

double _saldo;
String _titular;
int _numero;


Contabancaria(String titular, int numero, double saldo):
  _titular = '',
  _numero = 0,
  _saldo = 0.0 {

    this._titular = titular;
    this._numero = numero;
    this._saldo = saldo;
}

String get titular => _titular;
set titular(String value) {
  if (value.isNotEmpty) {
    _titular = value;
  } else {
    throw ArgumentError('O titular não pode ser vazio.');
  }
}

double get saldo => _saldo;
set saldo(double value) {
  if (value >= 0) {
    _saldo = value;
  } else {
    throw ArgumentError('O saldo não pode ser negativo.');
  }
}

int get numero => _numero;
set numero(int value) {
  if (value > 0) {
    _numero = value;
  } else {
    throw ArgumentError('O número da conta deve ser positivo.');
  }
}

double sacar(double valor) {
  if (valor <= 0) {
    throw ArgumentError('O valor do saque deve ser positivo.');
  }
  if (valor > _saldo) {
    throw ArgumentError('Saldo insuficiente para saque.');
  }
  _saldo -= valor;
  return _saldo;
}
double depositar(double valor) {
  if (valor <= 0) {
    throw ArgumentError('O valor do depósito deve ser positivo.');
  }
  _saldo += valor;
  return _saldo;
}

void exibirDetalhes() {
  print('Titular: $_titular');
  print('Número da conta: $_numero');
  print('Saldo: R\$ $_saldo'); 
  print('deseja realizar um saque/deposito?');
  String? opcao = stdin.readLineSync()?.toLowerCase();

  if (opcao == "saque") {
    print('Digite o valor do saque:');
    double valorSaque = double.parse(stdin.readLineSync()!);
    try {
      sacar(valorSaque);
      print('Saque realizado com sucesso. Saldo atual: R\$ $_saldo');
    } catch (e) {
      print('Erro ao realizar saque: $e');
    }
  } else if (opcao == 'deposito') {
    print('Digite o valor do depósito:');
    double valorDeposito = double.parse(stdin.readLineSync()!);
    try {
      depositar(valorDeposito);
      print('Depósito realizado com sucesso. Saldo atual: R\$ $_saldo');
    } catch (e) {
      print('Erro ao realizar depósito: $e');
    }
  } else if (opcao == 'nao'){
    print('Blz.');
  } else {
    print('Opção inválida. Por favor, escolha "saque" ou "deposito".');
  }
}
}

void main() {
  try {
    var conta = Contabancaria('João Silva', 12345, 1000.00);
    conta.exibirDetalhes();

    // Exemplo de uso do setter com validação
    conta.titular = 'Maria Oliveira';
    conta.numero = 67890;
    conta.saldo = 1500.00;
    print('\nApós atualização:');
    conta.exibirDetalhes();
  } catch (e) {
    print('Erro: $e');
  }
}