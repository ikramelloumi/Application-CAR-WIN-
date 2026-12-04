/// Profil utilisateur stocké localement.
class User {
  final String nom;
  final String prenom;
  final String email;
  final String password;

  const User({
    required this.nom,
    required this.prenom,
    required this.email,
    required this.password,
  });

  String get fullName => '$prenom $nom';
  String get initials =>
      '${prenom.isNotEmpty ? prenom[0] : ''}${nom.isNotEmpty ? nom[0] : ''}'
          .toUpperCase();

  Map<String, dynamic> toMap() =>
      {'nom': nom, 'prenom': prenom, 'email': email, 'password': password};

  factory User.fromMap(Map<String, dynamic> m) => User(
        nom: m['nom'] as String,
        prenom: m['prenom'] as String,
        email: m['email'] as String,
        password: m['password'] as String,
      );
}
