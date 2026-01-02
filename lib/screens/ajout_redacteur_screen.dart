import 'package:flutter/material.dart';
import '../models/redacteur.dart';
import '../services/redacteur_service.dart';

class AjoutRedacteurScreen extends StatefulWidget {
  const AjoutRedacteurScreen({super.key});

  @override
  State<AjoutRedacteurScreen> createState() => _AjoutRedacteurScreenState();
}

class _AjoutRedacteurScreenState extends State<AjoutRedacteurScreen> {
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  final RedacteurService _service = RedacteurService();

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _ajouterRedacteur() async {
    if (_nomController.text.isEmpty || _specialiteController.text.isEmpty) {
      // ⚠️ context utilisé avant un await → safe
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    final redacteur = Redacteur(
      nom: _nomController.text,
      specialite: _specialiteController.text,
    );

    await _service.ajouter(redacteur);

    if (!mounted)
      return; // ✅ Vérifie que le widget est encore monté avant d'utiliser context

    _nomController.clear();
    _specialiteController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Ajout Réussi"),
        content: const Text("Le rédacteur a été ajouté avec succès !"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter un Rédacteur"),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: "Nom du Rédacteur"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _specialiteController,
              decoration: const InputDecoration(
                labelText: "Spécialité du Rédacteur",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _ajouterRedacteur,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: const Text("Ajouter Rédacteur"),
            ),
          ],
        ),
      ),
    );
  }
}
