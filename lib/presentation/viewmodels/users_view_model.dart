import 'package:flutter/foundation.dart';
import '../../data/models/user.dart';
import '../../data/repositories/user_repository.dart';

class UsersViewModel extends ChangeNotifier {
  final UserRepository _repository = UserRepository();

  List<User> _users = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _repository.getUsers();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      _users = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

