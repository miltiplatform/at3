import 'package:drift/drift.dart';
import 'package:flutter_application_6/app_database.dart';

part 'produit_dao.g.dart';

@DriftAccessor(tables: [Produits])
class ProduitDAO extends DatabaseAccessor<ProduitsDatabase>
    with _$ProduitDAOMixin {

  // Constructeur
  ProduitDAO(ProduitsDatabase db) : super(db);

  /// Insère un nouveau produit
  Future<int> insertProduit(ProduitsCompanion produit) =>
      into(produits).insert(produit);

  /// Récupère tous les produits
  Future<List<Produit>> getAllProduits() => select(produits).get();

  /// Fournit un flux de tous les produits (pour StreamBuilder)
  Stream<List<Produit>> getProduitsStream() => select(produits).watch();

  /// Met à jour un produit existant
  Future<bool> updateProduit(Produit produit) => update(produits).replace(produit);

  /// Supprime un produit par son id
  Future<int> deleteProduitById(int id) =>
      (delete(produits)..where((tbl) => tbl.id.equals(id))).go();

  /// Récupère un produit par son id
  Future<Produit?> getProduitById(int id) =>
      (select(produits)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
}
