import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/network_provider.dart';
import '../models/user.dart';
import '../services/user_service.dart';

final userServiceProvider = Provider<UserService>((ref) {
  return UserService(ref.watch(apiClientProvider));
});

final usersProvider = FutureProvider<List<User>>((ref) async {
  return ref.watch(userServiceProvider).fetchUsers();
});

// family: id দিয়ে একজন user আনা
final userProvider = FutureProvider.family<User, int>((ref, id) async {
  return ref.watch(userServiceProvider).fetchUser(id);
});
