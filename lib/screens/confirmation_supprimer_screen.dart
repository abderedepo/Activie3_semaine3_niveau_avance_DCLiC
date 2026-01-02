import 'package:flutter/material.dart';
import '../models/redacteur.dart';
import '../services/redacteur_service.dart';

class SupprimerRedacteurScreen extends StatelessWidget {
  final Redacteur redacteur;
  const SupprimerRedacteurScreen({super.key, required this.redacteur});

  @override
  Widget build(BuildContext context) {
    final service = RedacteurService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Supprimer le Rédacteur"),
        backgroundColor: Colors.pink,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Êtes-vous sûr de vouloir supprimer ce rédacteur ?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                ),
                onPressed: () async {
                  if (redacteur.id != null) {
                    await service.supprimer(redacteur.id!);
                  }
                  if (!context.mounted) return;
                  Navigator.pop(context);
                },
                child: const Text("Supprimer le rédacteur"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
