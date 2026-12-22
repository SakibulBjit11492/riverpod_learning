import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../models/user.dart';

class UserService {
  final ApiClient _api;

  UserService(this._api);

  Future<List<User>> fetchUsers() {
    return _api.get(
      ApiEndpoints.users,
      parser: (data) => (data as List)
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<User> fetchUser(int id) {
    return _api.get(
      ApiEndpoints.userById(id),
      parser: (data) => User.fromJson(data as Map<String, dynamic>),
    );
  }
}
