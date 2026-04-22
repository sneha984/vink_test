import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/profile_model.dart';
import '../repository/profile_repository.dart';

final profileRepositoryProvider = Provider((ref) => ProfileRepository());

final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<ProfileModel>>((ref) {
      return ProfileController(ref);
    });

class ProfileController extends StateNotifier<AsyncValue<ProfileModel>> {
  final Ref ref;

  ProfileController(this.ref) : super(const AsyncLoading()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final data = await ref.read(profileRepositoryProvider).fetchProfile();
      state = AsyncData(data);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}
