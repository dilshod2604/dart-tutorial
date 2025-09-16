void main() {
  final result = seven(plus(five()));
  print('Result: $result');
}

int seven([Function? operator]) {
  if (operator != null) {
    return operator(7);
  }
  return 7;
}

int five([Function? operator]) {
  if (operator != null) {
    return operator(5);
  }
  return 5;
}

Function plus(int a) {
  return (b) {
    return a + b;
  };
}
