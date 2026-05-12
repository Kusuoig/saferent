import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';

part 'profile_providers.g.dart';

@riverpod
ProfileRepository profileRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = ProfileRemoteDataSourceImpl(supabase: supabase);
  return ProfileRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
Future<UserEntity> profileDetail(Ref ref, String userId) async {
  final repository = ref.read(profileRepositoryProvider);
  final result = await repository.getProfile(userId);
  return result.fold(
    (failure) => throw Exception(failure.message),
    (profile) => profile,
  );
}

@riverpod
class ProfileNotifier extends _$ProfileNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> updateProfile(UpdateProfileParams params) async {
    state = const AsyncValue.loading();
    final repository = ref.read(profileRepositoryProvider);
    final result = await repository.updateProfile(params);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) {
        final userId = Supabase.instance.client.auth.currentUser?.id;
        if (userId != null) ref.invalidate(profileDetailProvider(userId));
        return const AsyncValue.data(null);
      },
    );
  }

  Future<void> uploadAvatar(File image) async {
    state = const AsyncValue.loading();
    final repository = ref.read(profileRepositoryProvider);
    final result = await repository.uploadAvatar(image);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) {
        final userId = Supabase.instance.client.auth.currentUser?.id;
        if (userId != null) ref.invalidate(profileDetailProvider(userId));
        return const AsyncValue.data(null);
      },
    );
  }
}
