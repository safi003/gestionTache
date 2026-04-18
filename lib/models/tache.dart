enum Priorite { basse, moyenne, haute }

enum Statut { enCours, terminee }

class Tache {
  final String id;
  final String nom;
  final String description;
  final DateTime dateCreation;
  final DateTime dateModification;
  final DateTime dateEcheance;
  final bool estComplete;
  final Priorite priorite;
  final Statut statut;

  Tache({
    required this.id,
    required this.nom,
    required this.description,
    DateTime? dateCreation,
    DateTime? dateEcheance,
    DateTime? dateModification,
    this.estComplete = false,
    this.priorite = Priorite.moyenne,
    this.statut = Statut.enCours,
  }) : dateCreation = dateCreation ?? DateTime.now(),
       dateModification = dateModification ?? DateTime.now(),
       dateEcheance = dateEcheance ?? DateTime.now().add(Duration(days: 7));

  Tache copyWith({
    String? nom,
    String? description,
    bool? estComplete,
    DateTime? dateEcheance,
    Priorite? priorite,
    Statut? statut,
  }) {
    return Tache(
      id: id,
      nom: nom ?? this.nom,
      description: description ?? this.description,
      dateCreation: dateCreation,
      dateModification: DateTime.now(),
      dateEcheance: dateEcheance ?? this.dateEcheance,
      estComplete: estComplete ?? this.estComplete,
      priorite: priorite ?? this.priorite,
      statut: statut ?? this.statut,
    );
  }
}