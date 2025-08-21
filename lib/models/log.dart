class Log {
  final int? id;
  final int idUtilisateur;
  final String dateHeure;
  final String message;
  final String type;
  final bool superadmin;

  Log({
    this.id,
    required this.idUtilisateur,
    required this.dateHeure,
    required this.message,
    required this.type,
    required this.superadmin,
  });

  factory Log.fromJson(Map<String, dynamic> json) {
    return Log(
      id: json['id'],
      idUtilisateur: json['id_utilisateur'],
      dateHeure: json['date_heure'],
      message: json['message'],
      type: json['type'],
      superadmin: json['superadmin'] == 1 || json['superadmin'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_utilisateur': idUtilisateur,
      'date_heure': dateHeure,
      'message': message,
      'type': type,
      'superadmin': superadmin,
    };
  }
}