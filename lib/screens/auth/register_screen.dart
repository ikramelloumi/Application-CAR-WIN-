import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../routes/app_routes.dart';
import '../../services/auth_service.dart';
import '../../utils/date_utils.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../home_screen.dart';

/// Écran d'inscription : création du profil local.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _auth = AuthService();

  bool _showPassword = false;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nomCtrl.dispose();
    _prenomCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Champ obligatoire' : null;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    final user = User(
      nom: _nomCtrl.text.trim(),
      prenom: _prenomCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
    );
    final error = await _auth.register(user);
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _loading = false;
        _error = error;
      });
    } else {
      AppRoutes.replaceAll(context, HomeScreen(user: user));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer un profil')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(
                title: 'Inscription', subtitle: 'Créez votre profil local'),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _nomCtrl,
                      label: 'Nom',
                      icon: Icons.person_outline,
                      validator: _required,
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _prenomCtrl,
                      label: 'Prénom',
                      icon: Icons.badge_outlined,
                      validator: _required,
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _emailCtrl,
                      label: 'Adresse e-mail',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Champ obligatoire';
                        }
                        if (!AppDateUtils.isValidEmail(v)) {
                          return 'Format d\'e-mail invalide';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _passCtrl,
                      label: 'Mot de passe',
                      icon: Icons.lock_outline,
                      obscureText: !_showPassword,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Champ obligatoire';
                        if (v.length < 6) return 'Minimum 6 caractères';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _confirmCtrl,
                      label: 'Confirmer le mot de passe',
                      icon: Icons.lock_reset,
                      obscureText: !_showPassword,
                      validator: (v) => v != _passCtrl.text
                          ? 'Les mots de passe ne correspondent pas'
                          : null,
                    ),
                    CheckboxListTile(
                      value: _showPassword,
                      onChanged: (v) =>
                          setState(() => _showPassword = v ?? false),
                      title: const Text('Afficher les mots de passe'),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(_error!,
                            style: const TextStyle(color: Colors.red)),
                      ),
                    CustomButton(
                      label: 'Créer mon profil',
                      icon: Icons.check_circle_outline,
                      isLoading: _loading,
                      onPressed: _submit,
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('J\'ai déjà un profil'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
