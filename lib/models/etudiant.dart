class Etudiant {
  // late String prenom;
  // late String nom;
  // late int matricule;
  // late double _moyenne; // private variable

  // vous pouvez aussi utiliser le mot clé final pour rendre la variable immuable après l'initialisation
  // final String prenom;
  // final String nom;
  // final int matricule;
  // double _moyenne = 0.0; // private variable

  String prenom;
  String nom;
  int matricule;
  double note; // private variable

  // Constructeur
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required double note,
  }) : note = note;

  double get moyenne => note;

  set moyenne(double x){
    if(x >= 0 && x <= 20){
      note = x;
    } else {
      print("La moyenne doit être comprise entre 0 et 20");
    }
  }

  @override
  String toString() {
    return "Matricule: $matricule $prenom $nom a $note de moyenne";
  }

  static Etudiant fromMap(Map<String, dynamic> et){
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"]
    );
  }
}