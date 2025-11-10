import 'package:drift/drift.dart';
import '../app_database.dart';

class ProduitUI {
  String? id;
  String? libelle;
  String? description;
  String? photo;
  bool selected;

  ProduitUI({
    this.id,
    this.libelle,
    this.description,
    this.photo,
    this.selected = false,
  });

  /// Create ProduitUI from Drift-generated Produit class
  factory ProduitUI.fromDrift(Produit p) {
    return ProduitUI(
      id: p.id.toString(),
      libelle: p.libelle,
      description: p.description,
      photo: p.photo,
      selected: false, // in-memory only
    );
  }

  /// Convert ProduitUI to Drift companion for insert/update
  ProduitsCompanion toCompanion() {
    return ProduitsCompanion(
      id: id != null ? Value(int.parse(id!)) : Value.absent(),
      libelle: Value(libelle ?? ''),
      description: Value(description ?? ''),
      photo: Value(photo ?? ''),
    );
  }
}
