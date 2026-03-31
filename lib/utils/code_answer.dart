String normalizeTypedAnswer(String input) {
  var s = input.trim();

  while (s.endsWith(';')) {
    s = s.substring(0, s.length - 1).trimRight();
  }

  s = s.replaceAll(RegExp(r'\s+'), ' ');

  return s;
}

bool typedAnswerMatches(String input, String expected) {
  return normalizeTypedAnswer(input) == normalizeTypedAnswer(expected);
}
