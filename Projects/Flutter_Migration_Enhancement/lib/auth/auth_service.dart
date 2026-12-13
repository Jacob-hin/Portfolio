/// Auth Service - centralizes all Supabase authentication calls so widgets
/// don't talk to [Supabase] directly. Wraps sign-in, sign-up, sign-out,
/// password reset, and current-user lookups.
///
/// - [signInWithEmailPassword] -> signs a user in and returns an [AuthResponse]
/// - [signUPWithEmailPassword] -> registers a new user and returns an [AuthResponse]
/// - [signOut]                 -> ends the current session
/// - [getCurrentUserEmail]     -> returns the signed-in user's email or null
/// - [resetPassword]           -> sends a password reset email with a link
library;

import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // sign in with email and password
  Future<AuthResponse> signInWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // sign up with email and password
  Future<AuthResponse> signUPWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signUp(email: email, password: password);
  }

  // sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // get user email
  String? getCurrentUserEmail() {
    final session = _supabase.auth.currentSession;
    final user = session?.user;
    return user?.email;
  }

  // reset password
  Future<void> resetPassword(String email) async {
    await _supabase.auth.resetPasswordForEmail(
      email,
      redirectTo: 'http://localhost:3000/profile/resetpassword',
    );
  }
}
