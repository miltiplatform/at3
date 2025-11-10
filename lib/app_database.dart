import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

// 👇 this must match the name of your .dart file exactly
part 'app_database.g.dart';

@DataClassName('Produit')
class Produits extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get libelle => text().withLength(min: 2, max: 120)();
  TextColumn get description => text()();
  TextColumn get photo => text()();
}

@DriftDatabase(tables: [Produits])
class ProduitsDatabase extends _$ProduitsDatabase {
  ProduitsDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // ➕ Ajouter un produit
  Future<int> insertProduit(ProduitsCompanion produit) {
    return into(produits).insert(produit);
  }

  // 📖 Lire tous les produits
  Future<List<Produit>> getAllProduits() {
    return select(produits).get();
  }

  // 🔄 Mettre à jour un produit
  Future<bool> updateProduit(Produit produit) {
    return update(produits).replace(produit);
  }

  // ❌ Supprimer un produit
  Future<int> deleteProduit(int id) {
    return (delete(produits)..where((tbl) => tbl.id.equals(id))).go();
  }

  // 💡 Lire un produit par ID
  Future<Produit?> getProduitById(int id) {
    return (select(produits)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }
}

// Connexion à la base SQLite
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'produits.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
