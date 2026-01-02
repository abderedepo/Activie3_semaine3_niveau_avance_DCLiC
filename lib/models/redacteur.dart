class Redacteur {
  String? id;
  final String nom;
  final String specialite;

  Redacteur({this.id, required this.nom, required this.specialite});

  Map<String, dynamic> toMap() {
    return {'nom': nom, 'specialite': specialite};
  }

  factory Redacteur.fromFirestore(String id, Map<String, dynamic> data) {
    return Redacteur(id: id, nom: data['nom'], specialite: data['specialite']);
  }
}
