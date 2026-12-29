import 'package:flutter/material.dart';
import 'package:task_1/model/user_model.dart';
import 'package:task_1/repo/user_repo.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({required UserRepo userRepo}) : _userRepo = userRepo;

  String? _error = "";
  String? get error => _error;

  bool? _loading = false;
  bool? get loading => _loading;

  void setError(String? msg) {
    _error = msg;
    notifyListeners();
  }

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _userId = "";
  String? get userId => _userId;

  void setUserId(String? id) {
    _userId = id;
    notifyListeners();
  }

  UserModel? _users;
  UserModel? get users => _users;

  List<UserModel>? _allUsers = [];
  List<UserModel>? get allUsers => _allUsers;

  // authentication
  Future<bool> login(String email, String password) async {
    setLoading(true);
    setError(null);

    try {
      final uid = await _userRepo.login(email, password);
      setUserId(uid);
      await getUserByiD(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String email, String password, String name) async {
    setLoading(true);
    setError(null);

    try {
      final uid = await _userRepo.register(email, password);
      try {
        await _userRepo.addUser(
          uid,
          UserModel(id: uid, name: name, email: email),
        );
      } on Exception catch (profileError) {
        setError('Account created, but the profile could not be saved: $profileError');
      } finally {
        await _userRepo.signOut();
        setUserId(null);
      }
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> forgetPassword(String email) async {
    setLoading(true);
    setError(null);

    try {
      await _userRepo.forgetPassword(email);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> signOut() async {
    setLoading(true);
    setError(null);

    try {
      await _userRepo.signOut();
      _users = null;
      _allUsers = [];
      setUserId(null);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  // firestore
  Future<bool> addUser(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.addUser(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProfile(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.editProfile(id, model);
      _users = model;
      notifyListeners();
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteUser(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.deleteUser(id);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getUserByiD(String id) async {
    setLoading(true);
    setError(null);
    try {
      final user = await _userRepo.getUserByiD(id);
      _users = user;
      notifyListeners();
    } on Exception catch (e) {
      setError(e.toString());
      _users = null;
      notifyListeners();
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllUsers() async {
    setLoading(true);
    setError(null);
    try {
      final users = await _userRepo.getAllUsers();
      _allUsers = users;
      notifyListeners();
    } on Exception catch (e) {
      setError(e.toString());
      _allUsers = [];
      notifyListeners();
    } finally {
      setLoading(false);
    }
  }
}
