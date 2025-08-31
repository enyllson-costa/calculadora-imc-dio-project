class PesoZeradoException implements Exception {
  String message() => 'O peso não pode ser zero ou negativo.';

  @override
  String toString() => 'PesoZeradoException: $message';
}
