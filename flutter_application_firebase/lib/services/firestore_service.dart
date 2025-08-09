import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/mahasiswa.dart';

class FirestoreService {
  final CollectionReference _mahasiswaCollection = // Fixed: CollectionReference instead of CollectionReferences
      FirebaseFirestore.instance.collection('mahasiswa'); // Fixed: FirebaseFirestore instead of firebaseFirestore

  Stream<List<Mahasiswa>> getMahasiswa() {
    return _mahasiswaCollection.snapshots().map((snapshot) { // Fixed: map instead of Map
      return snapshot.docs.map((doc) {
        return Mahasiswa.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  Future<void> addMahasiswa(Mahasiswa mahasiswa) {
    return _mahasiswaCollection.add(mahasiswa.toMap());
  }

  Future<void> updateMahasiswa(Mahasiswa mahasiswa) {
    return _mahasiswaCollection.doc(mahasiswa.id).update(mahasiswa.toMap());
  }

  Future<void> deleteMahasiswa(String id) {
    return _mahasiswaCollection.doc(id).delete();
  }
}