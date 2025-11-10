import 'package:flutter/material.dart';
import '../dao/produit_dao.dart';
import '../models/produit_ui.dart';
import 'produit_box.dart';
import 'add_produit_form.dart';

class ProduitsList extends StatelessWidget {
  final ProduitDAO produitDAO;

  const ProduitsList({super.key, required this.produitDAO});

  void _showAddForm(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddProduitForm(
          onSubmit: (produit) async {
            await produitDAO.insertProduit(produit.toCompanion());
          },
        ),
      ),
    );
  }

  void _deleteProduit(ProduitUI produit) async {
    if (produit.id != null) {
      await produitDAO.deleteProduitById(int.parse(produit.id!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Produits'),
        backgroundColor: Colors.green,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddForm(context),
        child: const Icon(Icons.add),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<List<ProduitUI>>(
        stream: produitDAO.getProduitsStream().map(
          (list) => list.map((p) => ProduitUI.fromDrift(p)).toList(),
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final produits = snapshot.data;

          if (produits == null || produits.isEmpty) {
            return const Center(child: Text('Aucun produit ajouté'));
          }

          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final p = produits[index];
              return ProduitBox(
                produit: p,
                selProduit: p.selected,
                onChanged: (v) {
                  // Only update selected in memory
                  p.selected = v ?? false;
                },
                delProduit: () => _deleteProduit(p),
              );
            },
          );
        },
      ),
    );
  }
}
