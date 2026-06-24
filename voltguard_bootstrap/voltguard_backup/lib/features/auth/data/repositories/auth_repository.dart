import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_user.dart';

/// Provider for the AuthRepository instance.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(FirebaseAuth.instance);
});

/// Stream provider that yields the current authenticated [AppUser].
/// Used by the router to protect routes and resolve claims.
final authStateChangesProvider = StreamProvider<AppUser?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges();
});

class AuthRepository {
  AuthRepository(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  Stream<AppUser?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map((user) {
      if (user == null) return null;
      
      return AppUser(
        uid: user.uid,
        isAnonymous: user.isAnonymous,
        // In a full implementation, we would fetch claims from a custom token
        // or a users collection in Firestore here.
        role: user.isAnonymous ? 'technician' : 'admin', 
        colonyId: 'sector_7g', // Default for demo
      );
    });
  }

  /// Sign in anonymously for development and demo purposes.
  Future<void> signInAnonymously() async {
    try {
      await _firebaseAuth.signInAnonymously();
    } catch (e) {
      throw Exception('Failed to sign in anonymously: \$e');
    }
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
