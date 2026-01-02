import 'package:flutter/material.dart';
import '../screens/ajout_redacteur_screen.dart';
import '../screens/liste_redacteurs_screen.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.pinkAccent),
            child: const Text(
              'Menu de Navigation',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            title: const Text('Ajouter un Rédacteur'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AjoutRedacteurScreen(),
                ),
              );
            },
          ),
          ListTile(
            title: const Text('Informations des Rédacteurs'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ListeRedacteursScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
