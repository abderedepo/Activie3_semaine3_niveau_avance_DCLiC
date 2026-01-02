import 'package:flutter/material.dart';
import '../models/redacteur.dart';
import '../services/redacteur_service.dart';
import 'modifier_redacteur_screen.dart';
import 'confirmation_supprimer_screen.dart';

class ListeRedacteursScreen extends StatelessWidget {
  const ListeRedacteursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = RedacteurService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Informations des Rédacteurs"),
        backgroundColor: Colors.pink,
      ),
      body: StreamBuilder<List<Redacteur>>(
        stream: service.lireTous(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final redacteurs = snapshot.data!;
          if (redacteurs.isEmpty) {
            return const Center(child: Text("Aucun rédacteur trouvé"));
          }

          return ListView.builder(
            itemCount: redacteurs.length,
            itemBuilder: (context, index) {
              final r = redacteurs[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(
                    "Nom: ${r.nom}",
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text("Spécialité: ${r.specialite}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.grey),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ModifierRedacteurScreen(redacteur: r),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.grey),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  SupprimerRedacteurScreen(redacteur: r),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
