class Chauffeur {
  final int? id;
  final String nom;
  final String prenom;
  final String? telephone;
  final String? typePermis;
  final String? numeroPermis;
  final String? codePin;
  final int? idUtilisateur;

  Chauffeur({
    this.id,
    required this.nom,
    required this.prenom,
    this.telephone,
    this.typePermis,
    this.numeroPermis,
    this.codePin,
    this.idUtilisateur,
  });

  factory Chauffeur.fromJson(Map<String, dynamic> json) {
    return Chauffeur(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      telephone: json['telephone'],
      typePermis: json['type_permis'],
      numeroPermis: json['numero_permis'],
      codePin: json['code_pin'],
      idUtilisateur: json['id_utilisateur'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'type_permis': typePermis,
      'numero_permis': numeroPermis,
      'code_pin': codePin,
      'id_utilisateur': idUtilisateur,
    };
  }
}
