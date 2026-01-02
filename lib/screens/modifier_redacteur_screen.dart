import 'package:flutter/material.dart';
import '../models/redacteur.dart';
import '../services/redacteur_service.dart';

class ModifierRedacteurScreen extends StatefulWidget {
  final Redacteur redacteur;
  const ModifierRedacteurScreen({super.key, required this.redacteur});

  @override
  State<ModifierRedacteurScreen> createState() =>
      _ModifierRedacteurScreenState();
}

class _ModifierRedacteurScreenState extends State<ModifierRedacteurScreen> {
  late TextEditingController _nomController;
  late TextEditingController _specialiteController;
  final RedacteurService _service = RedacteurService();

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(
      text: widget.redacteur.specialite,
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _modifierRedacteur() async {
    if (_nomController.text.isEmpty || _specialiteController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    final newR = Redacteur(
      id: widget.redacteur.id,
      nom: _nomController.text,
      specialite: _specialiteController.text,
    );

    await _service.modifier(newR);

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Modification réussie"),
        content: const Text(
          "Les informations du rédacteur ont été mises à jour.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // popup
              Navigator.pop(context); // retour liste
            },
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
        title: const Text("Modifier le Rédacteur"),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: "Nom du rédacteur"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _specialiteController,
              decoration: const InputDecoration(
                labelText: "Spécialité du rédacteur",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _modifierRedacteur,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: const Text("Enregistrer les modifications"),
            ),
          ],
        ),
      ),
    );
  }
}
