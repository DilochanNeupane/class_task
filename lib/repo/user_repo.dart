import 'package:task_1/model/user_model.dart';

abstract class UserRepo {

  // authentication
  Future<String> login(String email, String password);
  Future<String> register(String email, String password);
  Future<void> forgetPassword(String email);
  Future<void> signOut();

  // firestore
  Future<void> addUser(String id, UserModel model);
  Future<void> editProfile(String id , UserModel model);
  Future<void> deleteUser(String id);
  Future<UserModel> getUserByiD(String id);
  Future<List<UserModel>> getAllUsers();
}