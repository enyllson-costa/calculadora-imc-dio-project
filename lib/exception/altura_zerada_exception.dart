class AlturaZeradaException implements Exception {
  String message() => 'A altura não pode ser zero ou negativa.';

  @override
  String toString() => 'AlturaZeradaException: $message';
}
