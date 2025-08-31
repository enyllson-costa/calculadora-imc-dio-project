import 'dart:convert';
import 'dart:io';

class ConsoleUtils {
  static String readStringInputWithText(String prompt) {
    print(prompt);
    return readStringInput();
  }

  static String readStringInput() {
    return stdin.readLineSync(encoding: utf8) ?? '';
  }

  static double readDoubleInputWithTextAndStop(String prompt, String stopKey) {
    var value = readStringInputWithText(prompt);

    if (value.toLowerCase() == stopKey.toLowerCase()) {
      print('Programa encerrado pelo usuário.');
      exit(0);
    }

    do {
      try {
        return double.parse(value);
      } catch (e) {
        print(
          'Entrada inválida. Por favor, insira um número válido ou aperte a tecla "S" para sair.',
        );
        value = readStringInputWithText(prompt);
      }
    } while (true);
  }
}
