import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static bool _initialized = false;

  Future<void> signInWithGoogle() async {
    try {
      if (!_initialized) {
        await _googleSignIn.initialize(
          serverClientId: '883206733760-0ojjmapb53ujrinlocg9apsv5k9mboi6.apps.googleusercontent.com',
        );
        _initialized = true;
      }

      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception('Google ID Token not found.');
      }

      final AuthResponse response = await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
      );

      if (response.session == null ||
          response.user == null ||
          _supabase.auth.currentUser == null) {
        throw Exception('Supabase did not return an authenticated user.');
      }
    } on AuthApiException catch (error) {
      if (error.statusCode == '401' &&
          error.message.toLowerCase().contains('invalid api key')) {
        throw Exception(
          'Supabase rejected the API key (401 Invalid API key). '
          'Verify SUPABASE_PUBLISHABLE_KEY and SUPABASE_URL.',
        );
      }
      rethrow;
    } catch (error) {
      throw Exception('Google Sign-In failed: $error');
    }
  }

  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    final response = await _supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );

    if (response.session == null ||
        response.user == null ||
        _supabase.auth.currentUser == null) {
      throw Exception('Supabase did not return an authenticated user.');
    }
  }

  Future<bool> hasFarmerDetails() async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      throw Exception('No authenticated user found.');
    }

    final record = await _supabase
        .from('farmer_details')
        .select('user_id')
        .eq('user_id', user.id)
        .maybeSingle();

    return record != null;
  }

  Future<bool> hasPaddyFields() async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      throw Exception('No authenticated user found.');
    }

    final record = await _supabase
        .from('farm_fields')
        .select('field_id')
        .eq('user_id', user.id)
        .limit(1)
        .maybeSingle();

    return record != null;
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
    await _googleSignIn.signOut();
  }
}
