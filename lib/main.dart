import 'package:flutter/material.dart';
import 'package:flutter_application_6/app_database.dart';
import 'ui/produits_list.dart'; // import your Products list screen
import 'dao/produit_dao.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final produitDAO = ProduitDAO(ProduitsDatabase()); // initialize your database DAO
  runApp(MainApp(produitDAO: produitDAO));
}

class MainApp extends StatelessWidget {
  final ProduitDAO produitDAO;

  const MainApp({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Produits App',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: ProduitsList(produitDAO: produitDAO), // your products list screen
    );
  }
}
