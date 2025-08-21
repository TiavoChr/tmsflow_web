class Facture {
  final int? id;
  final String? numero;
  final String? numeroTemp;
  final String dateEmission;
  final double montantHt;
  final double tva;
  final double totalTtc;
  final String tiersFacture;
  final bool estValidee;

  Facture({
    this.id,
    this.numero,
    this.numeroTemp,
    required this.dateEmission,
    required this.montantHt,
    required this.tva,
    required this.totalTtc,
    required this.tiersFacture,
    required this.estValidee,
  });

  factory Facture.fromJson(Map<String, dynamic> json) {
    return Facture(
      id: json['id'],
      numero: json['numero'],
      numeroTemp: json['numero_temp'],
      dateEmission: json['date_emission'],
      montantHt: (json['montant_ht'] as num).toDouble(),
      tva: (json['tva'] as num).toDouble(),
      totalTtc: (json['total_ttc'] as num).toDouble(),
      tiersFacture: json['tiers_facture'],
      estValidee: json['est_validee'] == 1 || json['est_validee'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'numero': numero,
      'numero_temp': numeroTemp,
      'date_emission': dateEmission,
      'montant_ht': montantHt,
      'tva': tva,
      'total_ttc': totalTtc,
      'tiers_facture': tiersFacture,
      'est_validee': estValidee,
    };
  }
}
