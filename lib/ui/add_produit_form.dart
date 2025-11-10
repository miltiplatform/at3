import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/produit_ui.dart';

class AddProduitForm extends StatefulWidget {
  final Function(ProduitUI) onSubmit;

  const AddProduitForm({super.key, required this.onSubmit});

  @override
  State<AddProduitForm> createState() => _AddProduitFormState();
}

class _AddProduitFormState extends State<AddProduitForm> {
  final _formKey = GlobalKey<FormState>();
  final _produit = ProduitUI();
  String? _pickedImagePath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _pickedImagePath = pickedFile.path;
        _produit.photo = _pickedImagePath;
      });
    }
  }

  void _saveProduit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      widget.onSubmit(_produit);
      Navigator.pop(context);
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      _pickedImagePath = null;
      _produit.libelle = null;
      _produit.description = null;
      _produit.photo = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un produit')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Libellé'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Champ requis' : null,
                onSaved: (v) => _produit.libelle = v,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Champ requis' : null,
                onSaved: (v) => _produit.description = v,
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: Theme.of(context).primaryColor),
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: _pickedImagePath != null
                            ? FileImage(File(_pickedImagePath!))
                            : const AssetImage(
                                    'assets/images/placeholder.png')
                                as ImageProvider,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton.icon(
                      onPressed: _resetForm,
                      icon: const Icon(Icons.restore_from_trash_rounded),
                      label: const Text('Réinitialiser'),
                    ),
                    ElevatedButton(
                      onPressed: _saveProduit,
                      child: const Text('Enregistrer'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
