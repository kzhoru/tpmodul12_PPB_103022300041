import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

 
  Future<void> addUser(String name, int age) {
    return users.add({'name': name, 'age': age});
  }


  Stream<QuerySnapshot> getUsers() {
    return users.snapshots();
  }
}
