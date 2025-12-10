import '../models/user.dart';
import '../services/user_api_service.dart';

class UserRepository {
  final UserApiService _apiService = UserApiService();

  Future<List<User>> getUsers() => _apiService.getUsers();
}

