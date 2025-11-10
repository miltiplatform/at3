import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_6/ui/ProduitDetails.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../models/produit_ui.dart';

class ProduitBox extends StatelessWidget {
  final ProduitUI produit;
  final bool selProduit;
  final Function(bool?)? onChanged;
  final VoidCallback? delProduit;

  const ProduitBox({
    super.key,
    required this.produit,
    this.selProduit = false,
    this.onChanged,
    this.delProduit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      child: Slidable(
        key: ValueKey(produit.id),
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(
              onPressed: (context) {
                delProduit?.call(); // Call the deletion callback
              },
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Supprimer',
              borderRadius: BorderRadius.circular(20),
            ),
          ],
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProduitDetails(produit: produit),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 100,
            decoration: BoxDecoration(
              color: Colors.yellow[300],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Checkbox(value: selProduit, onChanged: onChanged),
                const SizedBox(width: 10),
                if (produit.photo != null && produit.photo!.isNotEmpty)
                  Image.file(
                    File(produit.photo!),
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  )
                else
                  Image.asset(
                    'assets/images/placeholder.png',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    produit.libelle ?? '',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
