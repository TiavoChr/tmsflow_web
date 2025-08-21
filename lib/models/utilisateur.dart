class Utilisateur {
  final int id;
  final String nom;
  final String prenom;
  final String login;
  final String email;
  final String role;

  Utilisateur({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.login,
    required this.email,
    required this.role,
  });

  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      login: json['login'],
      email: json['email'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'login': login,
      'email': email,
      'role': role,
    };
  }
}
