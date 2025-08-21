class Voyage {
  final int? id;
  final String numero;
  final String date;
  final int idCamion;
  final int idChauffeur;
  final String statut;

  Voyage({
    this.id,
    required this.numero,
    required this.date,
    required this.idCamion,
    required this.idChauffeur,
    required this.statut,
  });

  factory Voyage.fromJson(Map<String, dynamic> json) {
    return Voyage(
      id: json['id'],
      numero: json['numero'],
      date: json['date'],
      idCamion: json['id_camion'],
      idChauffeur: json['id_chauffeur'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'numero': numero,
      'date': date,
      'id_camion': idCamion,
      'id_chauffeur': idChauffeur,
      'statut': statut,
    };
  }
}
