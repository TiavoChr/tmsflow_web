class Position {
  final int? id;
  final int idVoyage;
  final int? idFacture;
  final String adresse;
  final String? adresse2;
  final String? numero;
  final String? codePostal;
  final String type;
  final String? expediteur;
  final double poids;
  final double volume;
  final int colis;
  final String dateLivraison;
  final String statut;
  final String? remarques;
  final String? nomDestinataire;
  final String? telephoneDestinataire;
  final String? mailDestinataire;

  Position({
    this.id,
    required this.idVoyage,
    this.idFacture,
    required this.adresse,
    this.adresse2,
    this.numero,
    this.codePostal,
    required this.type,
    this.expediteur,
    required this.poids,
    required this.volume,
    required this.colis,
    required this.dateLivraison,
    required this.statut,
    this.remarques,
    this.nomDestinataire,
    this.telephoneDestinataire,
    this.mailDestinataire,
  });

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      id: json['id'],
      idVoyage: json['id_voyage'],
      idFacture: json['id_facture'],
      adresse: json['adresse'],
      adresse2: json['adresse2'],
      numero: json['numero'],
      codePostal: json['code_postal'],
      type: json['type'],
      expediteur: json['expediteur'],
      poids: (json['poids'] as num).toDouble(),
      volume: (json['volume'] as num).toDouble(),
      colis: json['colis'],
      dateLivraison: json['date_livraison'],
      statut: json['statut'],
      remarques: json['remarques'],
      nomDestinataire: json['nom_destinataire'],
      telephoneDestinataire: json['telephone_destinataire'],
      mailDestinataire: json['mail_destinataire'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_voyage': idVoyage,
      'id_facture': idFacture,
      'adresse': adresse,
      'adresse2': adresse2,
      'numero': numero,
      'code_postal': codePostal,
      'type': type,
      'expediteur': expediteur,
      'poids': poids,
      'volume': volume,
      'colis': colis,
      'date_livraison': dateLivraison,
      'statut': statut,
      'remarques': remarques,
      'nom_destinataire': nomDestinataire,
      'telephone_destinataire': telephoneDestinataire,
      'mail_destinataire': mailDestinataire,
    };
  }
}
