import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:task_1/model/user_model.dart';
import 'package:task_1/repo/user_repo.dart';

class UserRepoImpl implements UserRepo {

  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  UserRepoImpl({FirebaseAuth? firebaseAuth, FirebaseFirestore? db})
      : auth = firebaseAuth ?? FirebaseAuth.instance,
        firestore = db ?? FirebaseFirestore.instance;

  String name = "dilochan";
  late final CollectionReference<Map<String, dynamic>> collection=firestore.collection('users');

  @override
  Future<void> addUser(String id, UserModel model) {
    return firestore.collection('users').doc(id).set(model.toMap());
  }

  @override
  Future<void> deleteUser(String id) {
    return firestore.collection('users').doc(id).delete();
  }

  @override
  Future<void> editProfile(String id, UserModel model) {
    return firestore.collection('users').doc(id).set(model.toMap(), SetOptions(merge: true));
  }



  @override
  Future<String> login(String email, String password) async{
    final user = await auth.signInWithEmailAndPassword(
        email: email,
        password: password);
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception('Login failed');
    }
    return userId;

  }

  @override
  Future<String> register(String email, String password) async {
    final user = await auth.createUserWithEmailAndPassword(email: email, password: password);
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception('Registration failed');
    }
    return userId;

  }
  @override
  Future<void> signOut() {
    return auth.signOut();
  }

  @override
  Future<void> forgetPassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      if (error.code != 'user-not-found') rethrow;
    }
  }
  @override
  Future<List<UserModel>> getAllUsers() async{
    final data = await collection.get();

    List<UserModel> allUsers = [];

    for(int i=0; i<data.docs.length; i++){
      allUsers.add(UserModel.fromMap(data.docs[i].data()));
    }
    return allUsers;

  }

  @override
  Future<UserModel> getUserByiD(String id) async{
    final data = await collection.doc(id).get();
    final user = data.data();
    if (user == null) {
      throw Exception('User not found');
    }
    return UserModel.fromMap(user);

  }

}

