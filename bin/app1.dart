import 'package:app1/models/etudiant.dart';
import 'package:app1/models/enseignant.dart';
import 'package:app1/services/api_service.dart';


void main() async {

  print("Bonjour le monde");

  // Etudiant e = Etudiant("Ibrahima", "Diouf", 5044, 18.5);
  Etudiant e = Etudiant(matricule: 5044, nom: "Sow", prenom: "Betty", note: 18.5);
  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.note);

  print("_" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.note}");

  const annee = 2026;
  print("l'année est: $annee");
  
  print("_" * 100);

  print(e.toString());
  print("" * 100);
  print(e);

  Map<String, dynamic> etudiant = {
    "prenom": "Betty",
    "nom": "Sow",
    "matricule": 2041,
    "moyenne": 18.5,
    "note": 17.75
  };

  print("_" * 100);
  print("Les informations de l'étudiant sont: ");

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    matricule: etudiant["matricule"],
    prenom: etudiant["prenom"],
    nom: etudiant["nom"],
    note: etudiant["note"]
  );
  print("|" * 100);
  print("la methode FROM MAP");

  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 19;
  print(e3);

  print(e3.toString());

  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Awa",
      "nom": "Diouf",
      "matricule": 2021,
      "moyenne": 19.75,
      "note": 18.75
    },
    {
      "prenom": "Aminata",
      "nom": "Ndiaye",
      "matricule": 5011,
      "moyenne": 16.5,
      "note": 15.75
    },
  ];

  print("|" * 100);
  print("UTILISATION DE FOREACH");

  etudiants.forEach((e) {
    print(Etudiant.fromMap(e).toString());
  });

  print("|" * 100);
  print("UTILISATION DE FOR IN");
  var resulta;
  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }
  final result = await ApiService.getData("https://jsonplaceholder.typicode.com/users");
  print("-" * 100);
  List<Map<String, dynamic>> value= List<Map<String, dynamic>>.from(result);
  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    matiere: "IA", 
    prenom: "Ibrahima",
    nom: "Diouf", 
    matricule: 5044,
    );
  print("-" * 100);
  print("${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");

}