import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDatasource {
  Future<UserModel> signIn({required String email, required String password});
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String fullName,
    required String username,
  });
  Future<void> signOut();
  Future<void> resetPassword(String email);
  UserModel? getCurrentUser();
  Stream<UserModel?> authStateChanges();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final SupabaseClient supabaseClient;

  AuthRemoteDatasourceImpl(this.supabaseClient);

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final response = await supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw const AuthException('User is null after sign in');
    }

    final profileData = await supabaseClient
        .from('profiles')
        .select()
        .eq('id', response.user!.id)
        .single();

    profileData['email'] = response.user!.email;

    return UserModel.fromJson(profileData);
  }

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String fullName,
    required String username,
  }) async {
    final response = await supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName, 'username': username},
    );

    if (response.user == null) {
      throw const AuthException('User is null after sign up');
    }

    try {
      // Intenta insertar manualmente el perfil en caso de que no exista trigger en Supabase
      await supabaseClient.from('profiles').upsert({
        'id': response.user!.id,
        'full_name': fullName,
        'username': username,
        'avatar_url': null,
      });

      final profileData = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', response.user!.id)
          .single();

      profileData['email'] = response.user!.email;
      return UserModel.fromJson(profileData);
    } catch (_) {
      // Si todo falla, retornamos datos básicos
      return UserModel(
        id: response.user!.id,
        email: response.user!.email,
        fullName: fullName,
        username: username,
      );
    }
  }

  @override
  Future<void> signOut() async {
    await supabaseClient.auth.signOut();
  }

  @override
  Future<void> resetPassword(String email) async {
    await supabaseClient.auth.resetPasswordForEmail(email);
  }

  @override
  UserModel? getCurrentUser() {
    final session = supabaseClient.auth.currentSession;
    if (session == null) return null;

    final user = session.user;
    return UserModel(
      id: user.id,
      email: user.email,
      fullName: user.userMetadata?['full_name'] as String?,
      username: user.userMetadata?['username'] as String?,
      avatarUrl: user.userMetadata?['avatar_url'] as String?,
    );
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return supabaseClient.auth.onAuthStateChange.asyncMap((event) async {
      final user = event.session?.user;
      if (user == null) return null;

      try {
        final profileData = await supabaseClient
            .from('profiles')
            .select()
            .eq('id', user.id)
            .single();

        profileData['email'] = user.email;
        return UserModel.fromJson(profileData);
      } catch (_) {
        return UserModel(
          id: user.id,
          email: user.email,
          fullName: user.userMetadata?['full_name'] as String?,
          username: user.userMetadata?['username'] as String?,
          avatarUrl: user.userMetadata?['avatar_url'] as String?,
        );
      }
    });
  }
}
