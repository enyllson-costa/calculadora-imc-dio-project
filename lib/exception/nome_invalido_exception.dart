class NomeInvalidoException implements Exception {
  String message() => 'Nome inválido.';

  @override
  String toString() => 'NomeInvalidoException: $message';
}
