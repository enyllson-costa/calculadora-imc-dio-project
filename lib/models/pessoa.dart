import 'package:calculadora_imc_dio_project/exception/altura_zerada_exception.dart';
import 'package:calculadora_imc_dio_project/exception/peso_zerado_exception.dart';

class Pessoa {
  String _nome = '';
  double _peso = 0.0;
  double _altura = 0.0;

  Pessoa(this._nome, this._peso, this._altura);

  String getNome() {
    return _nome;
  }

  double getPeso() {
    return _peso;
  }

  double getAltura() {
    return _altura;
  }

  void setNome(String nome) {
    _nome = nome;
  }

  void setPeso(double peso) {
    _peso = peso;
  }

  void setAltura(double altura) {
    _altura = altura;
  }

  double calcularIMC() {
    try {
      if (_altura <= 0) {
        throw AlturaZeradaException();
      }

      if (_peso <= 0) {
        throw PesoZeradoException();
      }
    } on AlturaZeradaException {
      print(AlturaZeradaException);
    } on PesoZeradoException {
      print(PesoZeradoException);
    } catch (e) {
      print('Erro desconhecido: $e');
    }

    return _peso / (_altura * _altura);
  }

  String classificarIMC() {
    double imc = calcularIMC();

    if (imc < 16) {
      return 'Magreza grave';
    } else if (imc >= 16 && imc < 17) {
      return 'Magreza moderada';
    } else if (imc >= 17 && imc < 18.5) {
      return 'Magreza leve';
    } else if (imc >= 18.5 && imc < 25) {
      return 'Saudável';
    } else if (imc >= 25 && imc < 30) {
      return 'Sobrepeso';
    } else if (imc >= 30 && imc < 35) {
      return 'Obesidade grau I';
    } else if (imc >= 35 && imc < 40) {
      return 'Obesidade grau II';
    } else {
      return 'Obesidade grau III ou mórbida';
    }
  }
}
