
void main() {
  String texte = "AbC123!@#";

  List<String> chiffres = [];

  // récupérer les chiffres
  for (int i = 0; i < texte.length; i++) {
    String c = texte[i];

    if (RegExp(r'[0-9]').hasMatch(c)) {
      chiffres.add(c);
    }
  }

  // inverser les chiffres
  chiffres = chiffres.reversed.toList();

  int indexChiffre = 0;
  String resultat = "";

  for (int i = 0; i < texte.length; i++) {
    String c = texte[i];

    if (RegExp(r'[A-Z]').hasMatch(c)) {
      resultat += c.toLowerCase();
    } 
    else if (RegExp(r'[a-z]').hasMatch(c)) {
      resultat += c.toUpperCase();
    } 
    else if (RegExp(r'[0-9]').hasMatch(c)) {
      resultat += chiffres[indexChiffre];
      indexChiffre++;
    } 
    else {
      resultat += c;
    }
  }

  print("Résultat : $resultat");
}