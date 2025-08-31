import 'dart:async';

import 'package:calculadora_imc_dio_project/calculadora_imc_dio_project_ex.dart';
import 'package:calculadora_imc_dio_project/mocks/console_utils_mock.dart';
import 'package:calculadora_imc_dio_project/models/Pessoa.dart';
import 'package:calculadora_imc_dio_project/utils/console_utils.dart';
import 'package:test/test.dart';

void main() {
  group('Pessoa.calcularIMC', () {
    test('Person name validation', () {
      expect(() => Pessoa('', 70.0, 1.75), returnsNormally);
      expect(() => Pessoa(' ', 70.0, 1.75), returnsNormally);
      expect(() => Pessoa('Jo', 70.0, 1.75), returnsNormally);
      expect(() => Pessoa('Jhon', 70.0, 1.75), returnsNormally);
    });

    test('IMC calculation is correct for normal values', () {
      final pessoa = Pessoa('João', 70.0, 1.75);
      expect(pessoa.calcularIMC(), closeTo(22.86, 0.01));
    });

    test('IMC calculation is correct for zero weight', () {
      final pessoa = Pessoa('Bea', 0.0, 1.60);
      expect(() => pessoa.calcularIMC(), throwsA(isA<Exception>()));
    });

    test('IMC calculation throws when height is zero', () {
      final pessoa = Pessoa('Bella', 60.0, 0.0);
      expect(() => pessoa.calcularIMC(), throwsA(isA<Exception>()));
    });

    test('IMC calculation is correct for overweight', () {
      final pessoa = Pessoa('Igo', 90.0, 1.70);
      expect(pessoa.calcularIMC(), closeTo(31.14, 0.01));
    });
  });

  group('execute', () {
    test('should calculate IMC and print results', () {
      // Arrange
      final mockConsole = MockConsoleUtils();
      MockConsoleUtils.readStringInputWithText = (String text) => 'Jhon';
      MockConsoleUtils.readDoubleInputWithTextAndStop =
          (String text, String stop) {
            if (text.contains('peso')) return 70.0;
            if (text.contains('altura')) return 1.75;
            return 0.0;
          };

      final pessoa = Pessoa('Jhon', 70.0, 1.75);

      // Capture print output
      final printLog = <String>[];
      final spec = ZoneSpecification(
        print: (_, __, ___, String msg) {
          printLog.add(msg);
        },
      );

      // Act
      Zone.current.fork(specification: spec).run(() {
        execute();
      });

      // Assert
      expect(printLog.any((msg) => msg.contains('Calculadora IMC')), isTrue);
      expect(printLog.any((msg) => msg.contains('Nome: Jhon')), isTrue);
      expect(printLog.any((msg) => msg.contains('Peso: 70.0 kg')), isTrue);
      expect(printLog.any((msg) => msg.contains('Altura: 1.75 m')), isTrue);
      expect(printLog.any((msg) => msg.contains('IMC:')), isTrue);
      expect(printLog.any((msg) => msg.contains('Classificação:')), isTrue);
    });
  });
}
