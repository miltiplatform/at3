import 'dart:io';
import 'package:flutter/material.dart';
import '../models/produit_ui.dart'; // or '../data/base.dart' if using Produit instead of ProduitUI

class ProduitDetails extends StatelessWidget {
  final ProduitUI produit; // use Produit if your class is named Produit

  const ProduitDetails({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          produit.libelle ?? 'Détails du produit',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (produit.photo != null && produit.photo!.isNotEmpty)
                  Image.file(
                    File(produit.photo!),
                    height: 160,
                    width: 160,
                    fit: BoxFit.cover,
                  )
                else
                  Image.asset(
                    'assets/images/placeholder.png',
                    height: 160,
                    width: 160,
                    fit: BoxFit.cover,
                  ),
                const SizedBox(height: 16),
                Text(
                  'Libellé: ${produit.libelle ?? "-"}',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),
                Text(
                  'Description: ${produit.description ?? "-"}',
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
