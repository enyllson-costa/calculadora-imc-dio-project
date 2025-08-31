import 'dart:io';

import 'package:calculadora_imc_dio_project/exception/nome_invalido_exception.dart';
import 'package:calculadora_imc_dio_project/models/Pessoa.dart';
import 'package:calculadora_imc_dio_project/utils/console_utils.dart';

void execute() {
  print('\nCalculadora IMC');

  String? nome = ConsoleUtils.readStringInputWithText(
    '\nDigite o nome da pessoa:',
  );

  try {
    if (nome.trim().length < 3) {
      throw NomeInvalidoException();
    }
  } on NomeInvalidoException {
    nome = 'Pessoa sem nome';
    print(NomeInvalidoException);
  } catch (e) {
    print('Erro desconhecido: $e');
    exit(0);
  }

  double pesoInput = ConsoleUtils.readDoubleInputWithTextAndStop(
    '\nDigite o peso da pessoa (em kg):',
    'S',
  );
  double alturaInput = ConsoleUtils.readDoubleInputWithTextAndStop(
    '\nDigite a altura da pessoa (em metros):',
    'S',
  );

  var pessoa = Pessoa(nome, pesoInput, alturaInput);

  double imc = pessoa.calcularIMC();

  String classificacao = pessoa.classificarIMC();

  print('\nResultado:\n');
  print('Nome: ${pessoa.getNome()}');
  print('Peso: ${pessoa.getPeso()} kg');
  print('Altura: ${pessoa.getAltura()} m');
  print('IMC: ${imc.toStringAsFixed(2)}');
  print('Classificação: $classificacao');
}
