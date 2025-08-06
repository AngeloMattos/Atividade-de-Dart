// Classe abstrata
abstract class Funcionario {



  // Método abstrato
  double calcularSalario();
}

// Subclasse Desenvolvedor
class Desenvolvedor extends Funcionario {
  double horasTrabalhadas;
  double valorPorHora;

  Desenvolvedor(this.horasTrabalhadas, this.valorPorHora) ;

  
  double calcularSalario() {
    return horasTrabalhadas * valorPorHora;
  }
}

// Subclasse Gerente
class Gerente extends Funcionario {
  double salarioBase;
  double bonus;

  Gerente(this.salarioBase, this.bonus ) ;

  
  double calcularSalario() {
    return salarioBase + bonus;
  }
}

// Função principal
void main() {
  var dev = Desenvolvedor( 160, 50); // 160 horas, R$50/h
  var gerente = Gerente( 5000, 2000); // salário base + bônus

  print('Salário do Desenvolvedor: R\$ ${dev.calcularSalario()}');
  print('Salário do Gerente: R\$ ${gerente.calcularSalario()}');
}
