import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/redacteur.dart';

class RedacteurService {
  final CollectionReference _collection = FirebaseFirestore.instance.collection(
    'redacteurs',
  );

  Future<void> ajouter(Redacteur r) async {
    await _collection.add(r.toMap());
  }

  Stream<List<Redacteur>> lireTous() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Redacteur.fromFirestore(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  Future<void> modifier(Redacteur r) async {
    await _collection.doc(r.id).update(r.toMap());
  }

  Future<void> supprimer(String id) async {
    await _collection.doc(id).delete();
  }
}
