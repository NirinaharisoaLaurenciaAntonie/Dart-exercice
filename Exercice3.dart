
void main() {
  List<int> liste = [10, 3, 8, 20, 15];

  int maxDiff = 0;

  for (int i = 0; i < liste.length - 1; i++) {
    int diff = (liste[i] - liste[i + 1]).abs();

    if (diff > maxDiff) {
      maxDiff = diff;
    }
  }

  print("La plus grande différence est : $maxDiff");
}