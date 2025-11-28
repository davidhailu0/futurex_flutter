import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../core/secure_storage.dart';
import '../../core/dio_client.dart';
import 'data/auth_repository.dart';
import '../videos/data/video_repository.dart';
import '../profile/data/profile_repository.dart';

final secureStoreProvider = Provider((ref) => SecureStore());
final dioProvider = Provider((ref) {
  final store = ref.watch(secureStoreProvider);
  return createDio(
    store,
    baseUrl: 'http://localhost:3000/api',
  ); // set to your backend
});

final authRepoProvider = Provider(
  (ref) =>
      AuthRepository(ref.watch(dioProvider), ref.watch(secureStoreProvider)),
);
final videoRepoProvider = Provider(
  (ref) => VideoRepository(ref.watch(dioProvider)),
);
final profileRepoProvider = Provider(
  (ref) => ProfileRepository(ref.watch(dioProvider)),
);

final authStateProvider = StateProvider<bool>((ref) => false);
