class Camion {
  final int? id;
  final String immatriculation;
  final double capacite;
  final String type;

  Camion({
    this.id,
    required this.immatriculation,
    required this.capacite,
    required this.type,
  });

  factory Camion.fromJson(Map<String, dynamic> json) {
    return Camion(
      id: json['id'],
      immatriculation: json['immatriculation'],
      capacite: (json['capacite'] as num).toDouble(),
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'immatriculation': immatriculation,
      'capacite': capacite,
      'type': type,
    };
  }
}
