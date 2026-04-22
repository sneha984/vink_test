import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../repository/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final authControllerProvider = StateNotifierProvider<AuthController, bool>((
  ref,
) {
  return AuthController(
    ref,
    ref.read(authRepositoryProvider),
    ref.read(secureStorageProvider),
  );
});

final authErrorMessageProvider = StateProvider<String?>((ref) => null);

class AuthController extends StateNotifier<bool> {
  final Ref ref;
  final AuthRepository repository;
  final FlutterSecureStorage storage;

  AuthController(this.ref, this.repository, this.storage) : super(false);

  Future<bool> login(String username, String password) async {
    state = true;
    try {
      final data = await repository.login(username, password);

      final token = data['token'];
      final userId = data['user_id'];

      await storage.write(key: 'accessToken', value: token);
      await storage.write(key: 'user_id', value: userId.toString());

      return true;
    } catch (e) {
      ref.read(authErrorMessageProvider.notifier).state = e
          .toString()
          .replaceFirst('Exception: ', '');
      return false;
    } finally {
      state = false;
    }
  }
}
