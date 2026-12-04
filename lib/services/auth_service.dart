import '../models/user.dart';
import 'local_storage_service.dart';

/// Inscription, connexion et session (tout en local).
class AuthService {
  final _storage = LocalStorageService();

  /// Retourne un message d'erreur, ou null si tout s'est bien passé.
  Future<String?> register(User user) async {
    final users = await _storage.getUsers();
    final exists = users
        .any((u) => u.email.toLowerCase() == user.email.toLowerCase());
    if (exists) return 'Un profil existe déjà avec cette adresse e-mail.';
    users.add(user);
    await _storage.saveUsers(users);
    await _storage.saveSession(user.email);
    return null;
  }

  /// Retourne l'utilisateur si les identifiants sont corrects.
  Future<User?> login(String email, String password) async {
    final users = await _storage.getUsers();
    for (final u in users) {
      if (u.email.toLowerCase() == email.trim().toLowerCase() &&
          u.password == password) {
        await _storage.saveSession(u.email);
        return u;
      }
    }
    return null;
  }

  /// Utilisateur de la session en cours (ou null).
  Future<User?> currentUser() async {
    final email = await _storage.getSession();
    if (email == null) return null;
    final users = await _storage.getUsers();
    for (final u in users) {
      if (u.email == email) return u;
    }
    return null;
  }

  Future<void> logout() => _storage.clearSession();
}
