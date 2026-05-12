import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/core/errors/failures.dart';
import 'package:saferent/features/auth/data/models/user_model.dart';
import '../../domain/repositories/profile_repository.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getProfile(String userId);
  Future<UserModel> updateProfile(UpdateProfileParams params);
  Future<String> uploadAvatar(File image);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient supabase;

  ProfileRemoteDataSourceImpl({required this.supabase});

  @override
  Future<UserModel> getProfile(String userId) async {
    try {
      final response = await supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response == null) {
        // El perfil no existe (posible falta de trigger), intentamos crearlo
        final user = supabase.auth.currentUser;
        if (user != null && user.id == userId) {
          final newProfile = {
            'id': user.id,
            'full_name': user.userMetadata?['full_name'] ?? 'Usuario',
            'username': user.userMetadata?['username'] ?? 'user_${user.id.substring(0, 5)}',
          };
          await supabase.from('profiles').insert(newProfile);
          newProfile['email'] = user.email;
          return UserModel.fromJson(newProfile);
        } else {
          throw const ServerFailure('Profile not found');
        }
      }

      final email = supabase.auth.currentUser?.id == userId ? supabase.auth.currentUser?.email : null;
      if (email != null) response['email'] = email;

      return UserModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<UserModel> updateProfile(UpdateProfileParams params) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final updates = <String, dynamic>{};
      if (params.fullName != null) updates['full_name'] = params.fullName;
      if (params.username != null) updates['username'] = params.username;
      if (params.bio != null) updates['bio'] = params.bio;

      final response = await supabase
          .from('profiles')
          .update(updates)
          .eq('id', userId)
          .select()
          .single();

      return UserModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<String> uploadAvatar(File image) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final ext = image.path.split('.').last;
      final path = '$userId/avatar_${DateTime.now().millisecondsSinceEpoch}.$ext';

      await supabase.storage.from('avatars').upload(path, image);
      
      final url = supabase.storage.from('avatars').getPublicUrl(path);
      
      await supabase.from('profiles').update({'avatar_url': url}).eq('id', userId);
      
      return url;
    } on StorageException catch (e) {
      throw ServerFailure(e.message);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
