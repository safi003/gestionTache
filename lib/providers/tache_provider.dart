import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/models/tache.dart';

final tacheListProvider =
    StateNotifierProvider<TacheNotifier, List<Tache>>((ref) {
  return TacheNotifier();
});

class TacheNotifier extends StateNotifier<List<Tache>> {
  TacheNotifier() : super([]);

  void ajouterTache(Tache tache) {
    state = [...state, tache];
  }

  void supprimerTache(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}