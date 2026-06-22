import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserRepo {
  final CollectionReference _usersCollection =
      FirebaseFirestore.instance.collection('users');

  Future<List<UserModel>> getAllUsers() async {
    final querySnapshot = await _usersCollection.get();
    return querySnapshot.docs
        .map((doc) => UserModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  Future<void> addUser(UserModel user) async {
    await _usersCollection.doc(user.id).set(user.toJson());
  }

  Future<void> deleteUser(String id) async {
    await _usersCollection.doc(id).delete();
  }
}
