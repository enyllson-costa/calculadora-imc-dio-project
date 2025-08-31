class MockConsoleUtils {
  static String Function(String prompt)? readStringInputWithText;
  static double Function(String prompt, String stopKey)?
  readDoubleInputWithTextAndStop;

  static String readStringInputWithTextMethod(String prompt) {
    if (readStringInputWithText != null) {
      return readStringInputWithText!(prompt);
    }
    return '';
  }

  static double readDoubleInputWithTextAndStopMethod(
    String prompt,
    String stopKey,
  ) {
    if (readDoubleInputWithTextAndStop != null) {
      return readDoubleInputWithTextAndStop!(prompt, stopKey);
    }
    return 0.0;
  }
}
