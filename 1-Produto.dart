class Produto {
  // Atributos privados
  String _nome;
  double _preco;
  int _quantidade;

  // Construtor
  Produto(String nome, double preco, int quantidade):
        _nome = '',
        _preco = 0.0,
        _quantidade = 0 {
    this.nome = nome;
    this.preco = preco;
    this.quantidade = quantidade;
  }

  // Getter e Setter para nome
  String get nome => _nome;
  set nome(String value) {
    if (value.isNotEmpty) {
      _nome = value;
    } else {
      throw ArgumentError('O nome não pode ser vazio.');
    }
  }

  // Getter e Setter para preco
  double get preco => _preco;
  set preco(double value) {
    if (value >= 0) {
      _preco = value;
    } else {
      throw ArgumentError('O preço não pode ser negativo.');
    }
  }

  // Getter e Setter para quantidade
  int get quantidade => _quantidade;
  set quantidade(int value) {
    if (value >= 0) {
      _quantidade = value;
    } else {
      throw ArgumentError('A quantidade não pode ser negativa.');
    }
  }

  // Método para calcular o valor total em estoque
  double calcularValorEmEstoque() {
    return _preco * _quantidade;
  }

  // Método para exibir os detalhes
  void exibirDetalhes() {
    print('Produto: $_nome');
    print('Preço: R\$ $_preco');
    print('Quantidade: $_quantidade');
    print('Valor em estoque: R\$ ${calcularValorEmEstoque()}');
  }
}

void main() {
  try {
    var produto = Produto('Notebook', 3500.00, 10);
    produto.exibirDetalhes();

    // Exemplo de uso do setter com validação
    produto.preco = 4000.00;
    produto.quantidade = 12;
    print('\nApós atualização:');
    produto.exibirDetalhes();
  } catch (e) {
    print('Erro: $e');
  }
}


